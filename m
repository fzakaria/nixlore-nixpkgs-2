From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] watchexec: 1.20.6 -> 1.21.1
Date: Wed, 15 Mar 2023 20:35:49 +0000
Message-ID: <221367.c1470803949@nixpkgs.nixlore.dev>
In-Reply-To: <221367@nixpkgs.nixlore.dev>
References: <221367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221367#issuecomment-1470803949
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should fix build on aarch64-linux

```nix
  postPatch = ''
    rm .cargo/config
  '';
```
