From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: Rename the attribute to iproute2
Date: Mon, 07 Dec 2020 15:47:36 +0000
Message-ID: <103894.c740001670@nixpkgs.nixlore.dev>
In-Reply-To: <103894@nixpkgs.nixlore.dev>
References: <103894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103894#issuecomment-740001670
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want people to use it already before the deprecation kicks in? Then a release notes entry would be good.

Sorry, forgot to reply to that :o I'm currently aiming for the following (open to feedback/suggestions):
- Wait a bit to see if anyone complains or provides further feedback after the merge (seems unlikely but since I'm in no rush)
- A treewide PR to rename all usages in Nixpkgs to `iproute2` (~500 occurrences IIRC) and formally "deprecate" `iproute` by moving it into `aliases.nix`
  - This PR or a followup PR could also contain a release notes entry

I'll go ahead and merge this then :)
