From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update ledger-autosync
Date: Tue, 04 May 2021 08:28:11 +0000
Message-ID: <121655.rc625598885@nixpkgs.nixlore.dev>
In-Reply-To: <121655.patch.577e1c2c3fdc@nixpkgs.nixlore.dev>
References: <121655@nixpkgs.nixlore.dev> <121655.patch.577e1c2c3fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121655#discussion_r625598885
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/ledger-autosync/default.nix b/pkgs/applications/office/ledger-autosync/default.nix
> @@ -2,16 +2,24 @@
>  
>  python3Packages.buildPythonApplication rec {
>    pname = "ledger-autosync";
> -  version = "1.0.2";
> +  version = "1.0.2-0b674c";

I think generally we use `unstable-YYYY-MM-DD` for such situations when we don't have a pre-release fetched from git (like `nixUnstable`) or a release-candidate. I could live with those however if they are an established convention in nixpkgs already (or pythonPackages?). Just never saw this format before.
