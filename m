From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 1.12.0
Date: Fri, 07 Apr 2023 02:19:51 +0000
Message-ID: <225032.rc1160387364@nixpkgs.nixlore.dev>
In-Reply-To: <225032.patch.0823a787a739@nixpkgs.nixlore.dev>
References: <225032@nixpkgs.nixlore.dev> <225032.patch.0823a787a739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225032#discussion_r1160387364
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/wmbusmeters/default.nix b/pkgs/applications/radio/wmbusmeters/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    ln -s wmbusmeters $out/bin/wmbusmetersd
> +
> +    gzip -v9 -n -c wmbusmeters.1 >$out/share/man/man1/wmbusmeters.1.gz
> +    gzip -v9 -n -c wmbusmeters-admin.1 >$out/share/man/man1/wmbusmeters-admin.1.gz
> +    ln -s wmbusmeters.1.gz $out/share/man/man1/wmbusmetersd.1.gz
> +  '';
> +
> +  enableParallelBuilding = true;

```suggestion
```
This is default.
