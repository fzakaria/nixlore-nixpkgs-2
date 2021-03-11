From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Thu, 11 Mar 2021 16:22:30 +0000
Message-ID: <100871.c796860244@nixpkgs.nixlore.dev>
In-Reply-To: <100871@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#issuecomment-796860244
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we manage the user for the service?

```
Starting ipfs-cluster-init.service...
ipfs-cluster-init.service: Failed to determine user credentials: No such process
ipfs-cluster-init.service: Failed at step USER spawning /nix/store/yvdiqsnw2d5f04wcc6lgz5hl30711dfz-ipfs-cluster-0.13.0/bin/ipfs-cluster-service: No such process
```
