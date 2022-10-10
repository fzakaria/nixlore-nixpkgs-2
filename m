From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/s3fs-fuse: init
Date: Mon, 10 Oct 2022 22:56:28 +0000
Message-ID: <194034.rc991688512@nixpkgs.nixlore.dev>
In-Reply-To: <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
References: <194034@nixpkgs.nixlore.dev> <194034.patch.add472cb4e9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194034#discussion_r991688512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/s3fs-fuse.nix b/nixos/modules/services/network-filesystems/s3fs-fuse.nix
> @@ -0,0 +1,100 @@
> [...]
> +          The options passed to the s3fs command
> +        '';
> +        example = ''
> +          [
> +            "passwd_file=/root/.passwd-s3fs"
> +            "use_path_request_style"
> +            "allow_other"
> +            "url=https://ap-south-1.linodeobjects.com/" # Linode object storage

Not sure if we don't want to use a generic url here.

```suggestion
            "url=https://s3.example.com/"
```
