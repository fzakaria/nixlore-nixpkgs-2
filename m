From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bundler: 2.3.20 -> 2.3.21
Date: Thu, 01 Sep 2022 14:12:21 +0000
Message-ID: <188995.rc960707718@nixpkgs.nixlore.dev>
In-Reply-To: <188995.patch.d055a2ec1e75@nixpkgs.nixlore.dev>
References: <188995@nixpkgs.nixlore.dev> <188995.patch.d055a2ec1e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188995#discussion_r960707718
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/bundler/default.nix b/pkgs/development/ruby-modules/bundler/default.nix
> @@ -1,14 +1,31 @@
> [...]
>    postFixup = ''
>      sed -i -e "s/activate_bin_path/bin_path/g" $out/bin/bundle
>    '';
> +
> +  meta = with lib; {
> +    description = "Manage your Ruby application's gem dependencies";
> +    homepage = "https://bundler.io";
> +    license = "MIT";

```suggestion
    license = licenses.mit;
```
besides that, LGTM.
