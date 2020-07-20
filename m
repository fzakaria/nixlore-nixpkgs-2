From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] istioctl: init at 1.6.5
Date: Mon, 20 Jul 2020 15:51:23 +0000
Message-ID: <93484.c661124409@nixpkgs.nixlore.dev>
In-Reply-To: <93484@nixpkgs.nixlore.dev>
References: <93484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93484#issuecomment-661124409
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems like a pretty straightforward Go project:
> 
> ```
> $ istioctl/cmd/istioctl
> $ go build
> $ ls -l istioctl
> -rwxr-xr-x 1 daniel users 123085651 Jul 20 17:20 istioctl
> ```
> 
> So, this could just be built with `buildGoModule` or `buildGoPackage`. Building from source is highly preferred over packaging binaries.

Agreed and adapted! The binary is pretty huge though.`

```
$ du -ah (which istioctl)
101M	/nix/store/sxzlfz98ha3fwgp7831yc56zcdhb2hdn-istioctl-1.6.5/bin/istioctl
```
