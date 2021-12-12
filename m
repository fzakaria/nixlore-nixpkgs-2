From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonVPN official GUI client
Date: Sun, 12 Dec 2021 22:46:50 +0000
Message-ID: <140367.c991985340@nixpkgs.nixlore.dev>
In-Reply-To: <140367@nixpkgs.nixlore.dev>
References: <140367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140367#issuecomment-991985340
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @WolfangAukang how can I test it? If I copy-paste the derivation it tells me that it can't find `buildPythonPackages`. I am quite new to nix :(

Ouch, yeah, this is expected as it is using Python tooling and it won't build that way.

My recommendation would be forking the Nixpkgs repo, cloning it to your device, go to the cloned repo and use [nixpkgs-review](https://github.com/Mic92/nixpkgs-review) with the following command:
```
nixpkgs-review pr 147520 # This is the code for that PR
```
