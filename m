From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pip-tools: 6.3.1 -> 6.4.0"
Date: Fri, 07 Jan 2022 17:42:11 +0000
Message-ID: <152882.c1007601612@nixpkgs.nixlore.dev>
In-Reply-To: <152882@nixpkgs.nixlore.dev>
References: <152882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152882#issuecomment-1007601612
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I misunderstanding something?

```
[09:41:34] jon@nixos ~/projects/nixpkgs (master)
$ nix-build -A python3Packages.pip
/nix/store/11wvwr8f2dp4x8xjnrgqn3inmh418apn-python3.9-pip-21.1.3

# staging-next
[09:40:23] jon@nixos ~/projects/nixpkgs (staging-next)
$ nix-build -A python3Packages.pip
/nix/store/kq65p5y7l8zvhh7lh6bm7ihmga58pmy0-python3.9-pip-21.3.1
[09:40:39] jon@nixos ~/projects/nixpkgs (staging-next)
$ nix-build -A python3Packages.pip-tools
/nix/store/28a9a5fv5dy89ki12yfjcvl7z365a9g7-python3.9-pip-tools-6.4.0
```
