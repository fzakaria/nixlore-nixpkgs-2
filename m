From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] leanify: init at unstable-2022-12-04
Date: Sun, 26 Mar 2023 21:34:05 +0000
Message-ID: <223300.rc1148651152@nixpkgs.nixlore.dev>
In-Reply-To: <223300.patch.49fc798b2510@nixpkgs.nixlore.dev>
References: <223300@nixpkgs.nixlore.dev> <223300.patch.49fc798b2510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223300#discussion_r1148651152
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/leanify/default.nix b/pkgs/tools/misc/leanify/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      It removes unnecessary data (debug information, comments, metadata, etc.) and recompress the file to reduce file size.
> +      It will not reduce image quality at all.
> +    '';
> +    homepage = "https://github.com/JayXon/Leanify";
> +    changelog = "https://github.com/JayXon/Leanify/blob/master/CHANGELOG.md";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.mynacol ];
> +    platforms = platforms.all;

```suggestion
    platforms = platforms.linux;
```

or

```suggestion
    platforms = platforms.all;
    broken = stdenv.isDarwin;
```
