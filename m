From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible: add jmespath by default
Date: Thu, 19 May 2022 11:23:40 +0000
Message-ID: <173364.c1131567059@nixpkgs.nixlore.dev>
In-Reply-To: <173364@nixpkgs.nixlore.dev>
References: <173364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173364#issuecomment-1131567059
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraPackages`: by the way, I recently tried a very simple expression for `zabbix-api`.  I could make a PR but overall I'm unsure how to use the stuff.  For now I just
```nix
mkShell {
  packages = [ ansible zabbix-api ];
}
```
