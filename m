From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Fri, 26 Mar 2021 21:30:29 +0000
Message-ID: <115310.c808518808@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-808518808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's the case it could also be that grub doesn't reinstall the bootloader properly (e.g. forgetting to update some old files). What do you think @mweinelt

Really not a grub expert. I updated the package due to the boothole security vulnerability. If it doesn't work out for multiple people we might need to revert and report this issue upstream, or consult someone more knowledgable about the whole GRUB shebang in nixpkgs.
