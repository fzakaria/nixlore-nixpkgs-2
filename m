From: "siddharthverma314" <siddharthverma314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.10.8 pointer being freed was not allocated
Date: Sun, 04 Dec 2022 18:50:39 +0000
Message-ID: <202155.c1336489875@nixpkgs.nixlore.dev>
In-Reply-To: <202155@nixpkgs.nixlore.dev>
References: <202155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202155#issuecomment-1336489875
X-GitHub-Login: siddharthverma314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm facing the same issue after a recent update. I've pasted the result of `nix-shell -p nix-info --run "nix-info -m"` below. If anyone was able to solve the problem I'd love to know what the resolution was!

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.1.0, macOS 13.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
