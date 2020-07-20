From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] istioctl: init at 1.6.5
Date: Mon, 20 Jul 2020 17:02:57 +0000
Message-ID: <93484.c661193889@nixpkgs.nixlore.dev>
In-Reply-To: <93484@nixpkgs.nixlore.dev>
References: <93484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93484#issuecomment-661193889
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed and adapted!

Awesome :+1: 

> The binary is pretty huge though.`
> 
> ```
> $ du -ah (which istioctl)
> 101M	/nix/store/sxzlfz98ha3fwgp7831yc56zcdhb2hdn-istioctl-1.6.5/bin/istioctl
> ```

Strange. Here it's much smaller:

```
$ du -am `which istioctl`
36	/nix/store/kpzlm3vgbbs7s99sr4781z9phvc71nwa-istioctl-1.6.5/bin/istioctl
```
