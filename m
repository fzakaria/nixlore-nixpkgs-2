From: "frenck" <frenck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wled: 0.4.4 -> 0.5.0
Date: Mon, 14 Jun 2021 21:06:33 +0000
Message-ID: <126319.c860995157@nixpkgs.nixlore.dev>
In-Reply-To: <126319@nixpkgs.nixlore.dev>
References: <126319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126319#issuecomment-860995157
X-GitHub-Login: frenck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For my part: I'm sorry for the way I handled things too.

❤️ 

> We should figure out if we can set up HA in some way to explicitly mark it as unsupported by upstream (possibly by forcing home-assistant/core@dev/homeassistant/helpers/system_info.py#L41 to set installation_type to "NixOS Distribution: Unsupported by Home Assistant"?)

Hmmm... it should not report that. I think that that is something I'd figure out on the Home Assistant side of things as well. As it should clearly not show an installation that doesn't meet the Core installation requirements as the "Core" installation method.
