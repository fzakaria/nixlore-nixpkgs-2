From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] libav: mark as insecure
Date: Mon, 01 Feb 2021 17:11:14 +0000
Message-ID: <111330.c771011641@nixpkgs.nixlore.dev>
In-Reply-To: <111330@nixpkgs.nixlore.dev>
References: <111330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111330#issuecomment-771011641
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

however, the weird thing is that it's not changing the build ... but it appears that libav doesn't appear in the runtime closure anyway
```
$ nix-store --query --tree $(nix-build '<nixpkgs>' -A steam) | grep libav
[09:10:14] jon@jon-desktop /home/jon/projects/nixpkgs (master)
```
