From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jd-diff-patch: init at 1.4.0
Date: Wed, 06 Oct 2021 22:24:15 +0000
Message-ID: <140687.rc723718121@nixpkgs.nixlore.dev>
In-Reply-To: <140687.rc722864589@nixpkgs.nixlore.dev>
References: <140687@nixpkgs.nixlore.dev> <140687.rc722864589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140687#discussion_r723718121
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jd-diff-patch/default.nix b/pkgs/development/tools/jd-diff-patch/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  excludedPackages = [ "gae" "pack" ];
> +
> +  vendorSha256 = "sha256-w3mFra7Je+8qIDQMSyUYucoLZ6GtrZmr56O6xmihIYc=";
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "jd is a commandline utility and Go library for diffing and patching JSON values";

Done.
