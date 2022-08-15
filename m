From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mullvad-vpn: 2022.2 -> 2022.3"
Date: Mon, 15 Aug 2022 21:14:50 +0000
Message-ID: <186743.c1215828516@nixpkgs.nixlore.dev>
In-Reply-To: <186743@nixpkgs.nixlore.dev>
References: <186743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186743#issuecomment-1215828516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> perhaps it's better to revert first and then investigate the issue

Not really. We should first understand what and how something is broken and then try to understand it instead of blindly reverting an update. If we fail to understand why something is broken then it is fine to revert an update.

> Alright, let's revert this. It seems to be an upstream issue:
> [mullvad/mullvadvpn-app#3841](https://github.com/mullvad/mullvadvpn-app/issues/3841)

If there is an upstream issue that is generally affecting the software then this is a good reason to revert an update. Even better would be if we added a comment so that we know a certain version if broken and we shouldn't update to it again.
