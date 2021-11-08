From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kube3d missing arm platforms
Date: Mon, 08 Nov 2021 14:29:15 +0000
Message-ID: <144326.c963216764@nixpkgs.nixlore.dev>
In-Reply-To: <144326@nixpkgs.nixlore.dev>
References: <144326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144326#issuecomment-963216764
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone is up for testing it on aarch64-darwin semi-regularly I'm happy to swap the platform

---

```
[~]# uname -ms
Linux aarch64

[~]# nix shell nixpkgs#kube3d -c k3d version
k3d version v5.0.0
k3s version v1.22.2-k3s2 (default)
```
