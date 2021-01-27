From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Wed, 27 Jan 2021 16:53:24 +0000
Message-ID: <110632.rc565470666@nixpkgs.nixlore.dev>
In-Reply-To: <110632.patch.00138204d098@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.patch.00138204d098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r565470666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -17,26 +17,29 @@ in
> [...]
>      postUnpack = ''
>        mv $(find . -type f -name nxclient.tar.gz) .
>        mv $(find . -type f -name nxplayer.tar.gz) .
>        rm -r NX/
>        tar xf nxclient.tar.gz
>        tar xf nxplayer.tar.gz
>        rm $(find . -maxdepth 1 -type f)
> +      rm -rf NX/share/src/nxusb-legacy

```suggestion
      rm -r NX/share/src/nxusb-legacy
```
