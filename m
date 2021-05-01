From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github/workflows/format-comment: init
Date: Sat, 01 May 2021 09:49:02 +0000
Message-ID: <121379.c830598041@nixpkgs.nixlore.dev>
In-Reply-To: <121379@nixpkgs.nixlore.dev>
References: <121379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121379#issuecomment-830598041
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There should probably also be a second workflow that checks if the changes in every commit are properly formatted.

It won't run automatically after the `/format` action pushes as it would be from the default github actions token which won't start another action (the other PR actions wouldn't run either). It would need to use the same close/reopen hack from the rebase action or switch to another token which I'm planning to do as part of the rewrite.
