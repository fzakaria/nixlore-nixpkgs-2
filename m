From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lha: init at 2021-01-07
Date: Tue, 20 Jul 2021 22:02:49 +0000
Message-ID: <130848.rc673523551@nixpkgs.nixlore.dev>
In-Reply-To: <130848.patch.c4508944773a@nixpkgs.nixlore.dev>
References: <130848@nixpkgs.nixlore.dev> <130848.patch.c4508944773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130848#discussion_r673523551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/lha/default.nix b/pkgs/tools/archivers/lha/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "LHa is an archiver and compressor using the LZSS and Huffman encoding compression algorithms";
> +    longDescription = "LHa is an archiver and compressor commonly on AmigaOS, and MS-DOS and Windows (mostly in Japan)";
> +    platforms = platforms.unix;
> +    maintainers = [ maintainers.sander ];
> +
> +    # Some of the original LhA code has been rewritten and the current author

```suggestion
    maintainers = [ maintainers.sander ];
    # Some of the original LhA code has been rewritten and the current author
```
