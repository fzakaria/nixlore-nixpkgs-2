From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zellij: 0.15.0 -> 0.16.0
Date: Tue, 31 Aug 2021 15:41:38 +0000
Message-ID: <136281.c909353897@nixpkgs.nixlore.dev>
In-Reply-To: <136281@nixpkgs.nixlore.dev>
References: <136281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136281#issuecomment-909353897
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, seems like the command now needs to open a terminal for this to succeed:
```
Executing cargoInstallHook
failed to open terminal:
failed to open terminal:
ENOTTYENOTTY: Not a typewriter
: Not a typewriter
failed to open terminal:
ENOTTY: Not a typewriter
Finished cargoInstallHook
```
