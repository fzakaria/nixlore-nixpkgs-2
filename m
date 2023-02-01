From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursera-dl: fix api version problems
Date: Wed, 01 Feb 2023 02:54:16 +0000
Message-ID: <213835.rc1092713964@nixpkgs.nixlore.dev>
In-Reply-To: <213835.rc1092661991@nixpkgs.nixlore.dev>
References: <213835@nixpkgs.nixlore.dev> <213835.rc1092661991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213835#discussion_r1092713964
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/coursera-dl/default.nix b/pkgs/applications/misc/coursera-dl/default.nix
> @@ -41,6 +41,10 @@ in pythonPackages.buildPythonApplication rec {
>        url = "https://github.com/coursera-dl/coursera-dl/pull/789.patch";
>        sha256 = "sha256:07ca6zdyw3ypv7yzfv2kzmjvv86h0rwzllcg0zky27qppqz917bv";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/coursera-dl/coursera-dl/pull/839.patch";

Hhm good point. I should have used the commit as well on the previous 789 patch.
