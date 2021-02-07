From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sharness: Init at 1.1.0-dev
Date: Sun, 07 Feb 2021 15:52:48 +0000
Message-ID: <112309.rc571637695@nixpkgs.nixlore.dev>
In-Reply-To: <112309.patch.44b06c618b85@nixpkgs.nixlore.dev>
References: <112309@nixpkgs.nixlore.dev> <112309.patch.44b06c618b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112309#discussion_r571637695
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sharness/default.nix b/pkgs/development/libraries/sharness/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Portable shell library to write, run and analyze automated tests adhering to Test Anything Protocol (TAP)";
> +    homepage = "https://github.com/chriscool/sharness";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
