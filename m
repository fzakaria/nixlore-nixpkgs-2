From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electrum wayland foreign distro broken
Date: Thu, 09 Mar 2023 04:41:13 +0000
Message-ID: <220260.c1461269799@nixpkgs.nixlore.dev>
In-Reply-To: <220260@nixpkgs.nixlore.dev>
References: <220260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220260#issuecomment-1461269799
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@awb99 
looking at information you provided

this works for me
```
cd nixpkgs
git checkout 1eeea1f1922
nix-build vscodium
./result/bin/codium --verbose
```

but looking at your logs there are a lot of errors, maybe first one to focus on, is dbus not running ?

can you also confirm what package of vscodium you are using and from what version of nixpkgs (just in case)
