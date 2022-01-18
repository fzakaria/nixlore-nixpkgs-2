From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbxfs: init at 1.0.58
Date: Tue, 18 Jan 2022 09:33:14 +0000
Message-ID: <155134.rc786564589@nixpkgs.nixlore.dev>
In-Reply-To: <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
References: <155134@nixpkgs.nixlore.dev> <155134.patch.6b30949169f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155134#discussion_r786564589
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dbxfs/default.nix b/pkgs/tools/filesystems/dbxfs/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  buildInputs = [
> +    fusePackages.fuse_2
> +  ];
> +
> +  meta = with lib; {
> +    description = "Allows you to mount your Dropbox folder as if it were a local filesystem or SMB share";
> +    homepage = "https://thelig.ht/code/dbxfs/";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
