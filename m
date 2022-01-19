From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Proper unit file parser and clean/fix lower part of the script
Date: Wed, 19 Jan 2022 11:32:34 +0000
Message-ID: <154809.c1016371918@nixpkgs.nixlore.dev>
In-Reply-To: <154809@nixpkgs.nixlore.dev>
References: <154809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154809#issuecomment-1016371918
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~About me removing the comment from `parseKeyValues`: This is actually correct when parsing the output of `systemctl show` and not parsing a unit file.
This does not matter however because I also plan on dropping that subroutine entirely and replacing it by `systemctl show --value --property` so we don't have to do the splitting ourselves and can just let systemctl do it for us~~

I added a second commit that cleans up the lower part of the script and gets rid of `parseKeyValues`
