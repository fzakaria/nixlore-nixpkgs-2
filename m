From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] statik: unstable-2019-07-31 -> 0.1.7
Date: Mon, 28 Dec 2020 18:38:20 +0000
Message-ID: <107821.rc549447976@nixpkgs.nixlore.dev>
In-Reply-To: <107821.patch.69b69f4a823a@nixpkgs.nixlore.dev>
References: <107821@nixpkgs.nixlore.dev> <107821.patch.69b69f4a823a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107821#discussion_r549447976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/statik/default.nix b/pkgs/development/tools/statik/default.nix
> @@ -1,18 +1,22 @@
> [...]
> +    sha256 = "ahsNiac/3I2+PUqc90E73Brb99M68ewh9nWXoupfE3g=";
>    };
>  
> -  meta = with stdenv.lib; {
> +  vendorSha256 = "pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  subPackages = [ "." "fs" ];
> +  doCheck = false;

Can you add a comment why tests are disabled?
