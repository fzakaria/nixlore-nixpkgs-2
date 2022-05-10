From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Tue, 10 May 2022 22:21:35 +0000
Message-ID: <172098.rc869722981@nixpkgs.nixlore.dev>
In-Reply-To: <172098.rc868769239@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev> <172098.rc868769239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#discussion_r869722981
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-cherry-pick.yml b/.github/workflows/check-cherry-pick.yml
> @@ -0,0 +1,76 @@
> +name: "Check cherry-picks"
> +on:
> +  pull_request_target:

Does that happen often enough to justify running the action (with a full depth checkout that takes several minutes) on every PR push against non-release branches? Likely not.
