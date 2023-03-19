From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sun, 19 Mar 2023 20:33:34 +0000
Message-ID: <221183.rc1141464549@nixpkgs.nixlore.dev>
In-Reply-To: <221183.patch.ff68cad0728e@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.patch.ff68cad0728e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1141464549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    ++ lib.optionals stdenv.isDarwin [ Security ];
> +
> +  meta = with lib; {
> +    description = "Tool for working with a stack of patches";
> +    homepage = "https://git-ps.sh/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ alizter ];
> +    platforms = platforms.all;

```suggestion
```
rust sets this to linux + darwin
