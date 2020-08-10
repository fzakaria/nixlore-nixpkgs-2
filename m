From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: try fixing on darwin
Date: Mon, 10 Aug 2020 12:34:40 +0000
Message-ID: <90284.c671327685@nixpkgs.nixlore.dev>
In-Reply-To: <90284@nixpkgs.nixlore.dev>
References: <90284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90284#issuecomment-671327685
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible lingering issue with RPATH on ARMv7l:
```
checking for references to /tmp/nix-build-autogen-5.18.16.drv-0/ in /nix/store/vkxyf46py2kspqmsl4ivm2wlkcrh1x5f-autogen-5.18.16-bin...
RPATH of binary /nix/store/vkxyf46py2kspqmsl4ivm2wlkcrh1x5f-autogen-5.18.16-bin/bin/autogen contains a forbidden reference to /tmp/nix-build-autogen-5.18.16.drv-0/
builder for '/nix/store/28fqbf4c4k6h3v29s56rxg9lqabzyvcz-autogen-5.18.16.drv' failed with exit code 1
```
