From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cotp: init at 1.1.0
Date: Sun, 13 Nov 2022 00:11:47 +0000
Message-ID: <200434.rc1020821140@nixpkgs.nixlore.dev>
In-Reply-To: <200434.patch.54c8b865d7d9@nixpkgs.nixlore.dev>
References: <200434@nixpkgs.nixlore.dev> <200434.patch.54c8b865d7d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200434#discussion_r1020821140
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cotp/default.nix b/pkgs/applications/misc/cotp/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  buildInputs = lib.optionals stdenv.isLinux [ libxcb ]
> +    ++ lib.optionals stdenv.isDarwin [ AppKit ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/replydev/cotp";
> +    description = "Trustworthy, encrypted, command-line TOTP/HOTP authenticator app with import functionality";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [davsanchez];

```suggestion
    maintainers = with maintainers; [ davsanchez ];
```
