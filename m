From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bottles: fails to use gstreamer
Date: Sun, 22 Jan 2023 11:43:14 +0000
Message-ID: <207641.c1399462025@nixpkgs.nixlore.dev>
In-Reply-To: <207641@nixpkgs.nixlore.dev>
References: <207641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207641#issuecomment-1399462025
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Could this be why videos don't play in some games under Wine via Heroic?

Setting `GST_PLUGIN_PATH=/usr/lib32/gstreamer-1.0:/usr/lib64/gstreamer-1.0` will fix it in 64-bit games (not sure about other 32-bit games that aren't Oblivion).
However, the fact that this environment variable needs to be set at all makes me think that there is a bigger problem somewhere else.
