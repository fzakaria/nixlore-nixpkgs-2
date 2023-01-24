From: "crutonjohn" <crutonjohn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kns: init @ 86502949c31432bd95895cfb26d1c5893c533d5c
Date: Tue, 24 Jan 2023 03:44:50 +0000
Message-ID: <193995.c1401357331@nixpkgs.nixlore.dev>
In-Reply-To: <193995@nixpkgs.nixlore.dev>
References: <193995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193995#issuecomment-1401357331
X-GitHub-Login: crutonjohn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had to change the `rev` in `fetchFromGithub` such that it pointed to a full commit hash. it should also work if we just "pin" it to `master` as well if that aligns with how we should proceed with this. there is no release strategy or anything for this project so i'm not able to pin on a tag/release.

EDIT:

> it should also work if we just "pin" it to `master` as well if that aligns with how we should proceed with this.

i just realized that this _won't_ work because every new commit will result in a new sha256 sum, breaking this pkg as a result.
