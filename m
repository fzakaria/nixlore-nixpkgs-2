From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-vault: init at 0.0.11
Date: Fri, 04 Mar 2022 06:47:54 +0000
Message-ID: <161210.rc819306357@nixpkgs.nixlore.dev>
In-Reply-To: <161210.patch.90c51e1444bd@nixpkgs.nixlore.dev>
References: <161210@nixpkgs.nixlore.dev> <161210.patch.90c51e1444bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161210#discussion_r819306357
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/cf-vault/default.nix b/pkgs/tools/admin/cf-vault/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = ''
> +      A tool for managing your Cloudflare credentials, securely..
> +    '';
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ viraptor ];
> +    platforms = platforms.linux ++ platforms.darwin;

Default for `buildGoModule`.
```suggestion
```
