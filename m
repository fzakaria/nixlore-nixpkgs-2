From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: enable debug info
Date: Sun, 26 Dec 2021 10:06:25 +0000
Message-ID: <146961.c1001144015@nixpkgs.nixlore.dev>
In-Reply-To: <146961@nixpkgs.nixlore.dev>
References: <146961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146961#issuecomment-1001144015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, x86_64-linux got to 96% of the limit, so that perhaps also isn't safe over long term.
```
$ nix path-info -s ./result*
/nix/store/45j5s96ivk8k4d61cayr0hla67s7bi7i-qemu-6.1.0-ga            762520
/nix/store/h6381cwzaw6fs9dzv9bgz0mgjnxk3vfx-qemu-6.1.0           1132452408
/nix/store/lyvqx84m4w02q3p2qxi3vh4c70dybi8a-qemu-6.1.0-debug      924265248
```
