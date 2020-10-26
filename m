From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sftpman: init at 1.1.3
Date: Mon, 26 Oct 2020 16:15:00 +0000
Message-ID: <101774.rc512086348@nixpkgs.nixlore.dev>
In-Reply-To: <101774.patch.5475bdc4b1d2@nixpkgs.nixlore.dev>
References: <101774@nixpkgs.nixlore.dev> <101774.patch.5475bdc4b1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101774#discussion_r512086348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sftpman/default.nix b/pkgs/tools/filesystems/sftpman/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/sftpman help
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/spantaleev/sftpman";
> +    description = "Application that handles sshfs/sftp file systems mounting";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3;
    platforms = platforms.all;
```

If it is available on all platforms. If not you would need to adjust that.
