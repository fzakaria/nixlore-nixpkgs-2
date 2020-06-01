From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] firmwareLinuxNonfree: 2020-01-22 -> 2020-05-19
Date: Mon, 01 Jun 2020 17:47:31 +0000
Message-ID: <89311.c637010807@nixpkgs.nixlore.dev>
In-Reply-To: <89311@nixpkgs.nixlore.dev>
References: <89311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89311#issuecomment-637010807
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR does not fit CONTRIBUTING.md

You should backport commit using `git cherry-pick -x` which makes it very easy to verify the change has been already merged to master first.

Also the PR title should start with `[20.03]` not `[backport]`.
