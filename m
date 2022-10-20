From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rPackages.deldir fails to build on Darwin
Date: Thu, 20 Oct 2022 22:51:24 +0000
Message-ID: <196940.c1286245950@nixpkgs.nixlore.dev>
In-Reply-To: <196940@nixpkgs.nixlore.dev>
References: <196940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196940#issuecomment-1286245950
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closest package name I found is `nix-eval-jobs`
and it failed:
```
$ nix-eval-jobs  -I . pkgs/top-level/release-r.nix --arg supportedSystems '["x86_64-darwin"]'
warning: `--gc-roots-dir' not specified
error: value is a set while a Boolean was expected
error: unexpected EOF reading a line
```
