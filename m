From: "Granitosaurus" <Granitosaurus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Publii: desktop CMS for creating static websites
Date: Tue, 19 Dec 2023 06:11:58 +0000
Message-ID: <193461.c1862183360@nixpkgs.nixlore.dev>
In-Reply-To: <193461@nixpkgs.nixlore.dev>
References: <193461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193461#issuecomment-1862183360
X-GitHub-Login: Granitosaurus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As mentioned [here](https://github.com/NixOS/nixpkgs/pull/271107#issuecomment-1833574215), know issue but unsure how I can fix it maybe worth asking at NixOS-discourse or upstream at Publii if there is a known / easy-solution. Quick look through the issues on GitHub (Publii) didn't show something to me but sadly no time atm. to dig deeper.

Thanks! Forcing chmod 644 on all Publii project files does fix this (e.g. `cd ~/Documents/Publii && fd --type f --exec chmod 664 {}`). My bet is it's related to Node runtime as it's notoriously clunky as a desktop runtime.
