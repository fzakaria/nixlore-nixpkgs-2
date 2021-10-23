From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] urbackup-client: init at 2.4.11
Date: Sat, 23 Oct 2021 18:33:37 +0000
Message-ID: <140504.rc735000405@nixpkgs.nixlore.dev>
In-Reply-To: <140504.patch.334f3b167696@nixpkgs.nixlore.dev>
References: <140504@nixpkgs.nixlore.dev> <140504.patch.334f3b167696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140504#discussion_r735000405
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/urbackup-client/default.nix b/pkgs/applications/backup/urbackup-client/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    sha256 = "0cciy9v1pxj9qaklpbhp2d5rdbkmfm74vhpqx6b4phww0f10wvzh";
> +  };
> +
> +  configureFlags = [ "--enable-embedded-cryptopp" ];
> +  buildInputs = [ wxGTK30 zlib zstd ];
> +
> +  meta = with lib; {
> +    description = "An easy to setup Open Source client/server backup system, that through a combination of image and file backups accomplishes both data safety and a fast restoration time";

```suggestion
    description = "An easy to setup Open Source client/server backup system";
```

I'd shorten this a bit, and move the details to longDescription
