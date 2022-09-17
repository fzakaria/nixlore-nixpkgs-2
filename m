From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/plasma5: add a few extra things by default
Date: Sat, 17 Sep 2022 11:40:18 +0000
Message-ID: <175738.c1250055910@nixpkgs.nixlore.dev>
In-Reply-To: <175738@nixpkgs.nixlore.dev>
References: <175738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175738#issuecomment-1250055910
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A NixOS changelog entry is needed for this. 
```
error:
       Failed assertions:
       - You have set services.power-profiles-daemon.enable = true;
       which conflicts with services.tlp.enable = true;
```
I am quite surprised to see a feature like this enabled by default.
