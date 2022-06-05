From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexicon: 3.9.4 -> 3.11.2
Date: Sun, 05 Jun 2022 17:44:09 +0000
Message-ID: <176287.rc889717559@nixpkgs.nixlore.dev>
In-Reply-To: <176287.patch.b1595423bee7@nixpkgs.nixlore.dev>
References: <176287@nixpkgs.nixlore.dev> <176287.patch.b1595423bee7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176287#discussion_r889717559
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/softlayer/default.nix b/pkgs/development/python-modules/softlayer/default.nix
> @@ -3,54 +3,65 @@
> [...]
>    meta = with lib; {
> -    broken = (stdenv.isLinux && stdenv.isAarch64) || stdenv.isDarwin;
> +    broken = stdenv.isDarwin;
>      description = "Python libraries that assist in calling the SoftLayer API";
>      homepage = "https://github.com/softlayer/softlayer-python";
> +    changelog = "https://github.com/softlayer/softlayer-python/blob/${src.rev}/CHANGELOG.md";
>      license = licenses.mit;
>      maintainers = with maintainers; [ ];

Please consider adding yourself here.
