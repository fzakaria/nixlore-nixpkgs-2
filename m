From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 3.0.18 -> 3.0.21
Date: Mon, 27 Mar 2023 09:14:17 +0000
Message-ID: <221297.c1484789564@nixpkgs.nixlore.dev>
In-Reply-To: <221297@nixpkgs.nixlore.dev>
References: <221297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221297#issuecomment-1484789564
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! How do you keep proton-mail running in the background? blush

Yep, not ideal but I have one for home-manager here: https://github.com/NixOS/nixpkgs/issues/126174#issuecomment-1270291680. However it doesn't work at boot, apparently because it start too early for being able to prompt the password somehow. It does work whenever you restart it though.
