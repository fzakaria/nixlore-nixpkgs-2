From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XEmbed tray icons on MATE became broken
Date: Mon, 26 Dec 2022 08:54:43 +0000
Message-ID: <122053.c1365009284@nixpkgs.nixlore.dev>
In-Reply-To: <122053@nixpkgs.nixlore.dev>
References: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-1365009284
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically, reverting cd65dfa14cd2b0e665dd37595ded55b23f1e52cd on nixos-unstable fixes the issue. **But** I am not sure if this is the right way (waylandSupport?!). Since it is something propagated, maybe all we need is find out the package that need mesa (or what mesa propagates) as optional dependency and add the missing mesa :thinking: I wonder if diffoscope will be useful for this case :upside_down_face:

https://user-images.githubusercontent.com/20080233/209528265-de1b6520-086e-4048-9b0b-e6476920e2eb.png
