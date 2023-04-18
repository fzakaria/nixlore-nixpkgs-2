From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] base16384: init at 2.2.2
Date: Tue, 18 Apr 2023 02:20:42 +0000
Message-ID: <221060.rc1169421777@nixpkgs.nixlore.dev>
In-Reply-To: <221060@nixpkgs.nixlore.dev>
References: <221060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221060#discussion_r1169421777
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/base16384/default.nix b/pkgs/tools/text/base16384/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Encode binary files to printable utf16be";
> +    homepage = "https://github.com/fumiama/base16384";
> +    changelog = "https://github.com/fumiama/base16384/releases/tag/v${version}";
> +    license = licenses.gpl3Only;

```suggestion
    license = licenses.gpl3Plus;
```

https://github.com/fumiama/base16384/commit/e270980b37cc23d6f69dc2a4c4feb0f676334369
