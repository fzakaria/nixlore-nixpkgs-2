From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talosctl: provide path to UEFI firmware
Date: Fri, 08 Apr 2022 08:50:22 +0000
Message-ID: <167836.c1092614664@nixpkgs.nixlore.dev>
In-Reply-To: <167836@nixpkgs.nixlore.dev>
References: <167836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167836#issuecomment-1092614664
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering `talosctl` itself is 94.8M, I'd say these 8M can be tolerated.

We're missing a couple of `ldflags`, it be smaller when they are set. 

https://github.com/siderolabs/talos/blob/v1.0.1/Makefile#L69
