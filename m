From: "NireBryce" <NireBryce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add postResumeCommands option
Date: Thu, 25 Jul 2024 20:27:54 +0000
Message-ID: <240651.c2251339222@nixpkgs.nixlore.dev>
In-Reply-To: <240651@nixpkgs.nixlore.dev>
References: <240651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240651#issuecomment-2251339222
X-GitHub-Login: NireBryce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I get it now.  (I'm also here because of impermanence)

But in terms of clarity, the nixpkgs description seems accidentally misleading:
```nix
description =  ''
    Shell commands to be executed immediately after attempting to resume.
'';
```
 ([nixpkgs/modules/system/boot/stage-1.nix](https://github.com/NixOS/nixpkgs/blob/45cbf8d42fff56fcac72bbd31292eb381134be93/nixos/modules/system/boot/stage-1.nix#L526))
