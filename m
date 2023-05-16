From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] outline: 0.68.1 -> 0.69.2
Date: Tue, 16 May 2023 22:22:14 +0000
Message-ID: <232235.c1550433349@nixpkgs.nixlore.dev>
In-Reply-To: <232235@nixpkgs.nixlore.dev>
References: <232235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232235#issuecomment-1550433349
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are unfortunately too close the release for this PR, also, it should add release notes and instructions for the automatic migrations that can cause problems to the database.
> And alas, we do not have Outline NixOS tests as far as I see it. Please wait for the branch-off (22th May).

Apparently, automatic migrations don't need any instructions (they are automatic), and a warning on 0.69.0 release points towards rolling `latest` users who use non-extensively tested versions
