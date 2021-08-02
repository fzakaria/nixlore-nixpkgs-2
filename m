From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klavaro: 3.11 -> 3.13, espeak support
Date: Mon, 02 Aug 2021 06:09:40 +0000
Message-ID: <129707.c890748701@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707#issuecomment-890748701
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than 1 GB is a lot for such a simple program. It would be good to document it in longDescription.

I noticed that 2 icons are missing:

![Screenshot from 2021-08-02 08-05-14](https://user-images.githubusercontent.com/91113/127811948-0c514e0a-ef93-4a39-a4ea-8b734a4e9700.png)

I installed espeak, but don't hear anything. How should it work?

```
[davidak@gaming:~]$ nix-env -f channel:nixos-unstable -iA espeak
installing 'espeak-ng-1.50'
building '/nix/store/vdszlnjy16h3qnfvdk54yb193rn0vydp-user-environment.drv'...
created 339 symlinks in user environment
```
