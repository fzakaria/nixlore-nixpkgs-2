From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xivlauncher: 1.0.3 -> 1.0.4
Date: Mon, 19 Jun 2023 20:03:37 +0000
Message-ID: <238612.c1597697642@nixpkgs.nixlore.dev>
In-Reply-To: <238612@nixpkgs.nixlore.dev>
References: <238612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238612#issuecomment-1597697642
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on further testing, something seems not entirely happy (~~symptoms: not able to type in Wotsit~~ this was a different thing):

![image](https://github.com/NixOS/nixpkgs/assets/9433472/5e620173-9fe0-4a14-bdcf-0a852d7e939d)

but I _think_ this is related to chatter I saw in discord over the last couple of days, and opening winecfg and changing the emulated Windows version to Windows 7 (from Windows 10) seems to have fixed it, so I think this is not a packaging problem.
