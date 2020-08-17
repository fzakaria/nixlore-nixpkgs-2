From: "sir4ur0n" <sir4ur0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: 11.0.8+10 -> 11.0.8-ga
Date: Mon, 17 Aug 2020 08:29:41 +0000
Message-ID: <95123.c674740379@nixpkgs.nixlore.dev>
In-Reply-To: <95123@nixpkgs.nixlore.dev>
References: <95123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95123#issuecomment-674740379
X-GitHub-Login: sir4ur0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, can this PR be reviewed/merged please? I have the same problem for the last few days:
```
# A LOT of output
stripping (with command strip and flags -S) in /nix/store/7q3hx50k458la5yssrl7mqisg98lpqij-openjfx-modular-sdk-12-14/. 
patching script interpreter paths in /nix/store/7q3hx50k458la5yssrl7mqisg98lpqij-openjfx-modular-sdk-12-14
checking for references to /build/ in /nix/store/7q3hx50k458la5yssrl7mqisg98lpqij-openjfx-modular-sdk-12-14...
output '/nix/store/7q3hx50k458la5yssrl7mqisg98lpqij-openjfx-modular-sdk-12-14' is not allowed to refer to the following paths:
  /nix/store/v2brw3j6nwfq2jzib97n7knr09ckqv2a-openjdk-headless-11.0.8+10
cannot build derivation '/nix/store/74dk6rzwqignfzpb0vrq75dm2lpzapgy-openjdk-12.0.2-ga.drv': 1 dependencies couldn't be built
# blabla
```

I understand this PR would fix it?
