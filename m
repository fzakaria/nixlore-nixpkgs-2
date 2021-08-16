From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mark wayland broken on Darwin/Big Sur
Date: Mon, 16 Aug 2021 06:33:45 +0000
Message-ID: <123686.c899259772@nixpkgs.nixlore.dev>
In-Reply-To: <123686@nixpkgs.nixlore.dev>
References: <123686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123686#issuecomment-899259772
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this still apply? I was able to compile wayland without issue.

```
> nix-build . -A wayland
/nix/store/zmc8q7qf5z4vyqs5rzj5jxd7gilcmjkf-wayland-1.19.0
```
