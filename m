From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 06:42:29 +0000
Message-ID: <150548.c993208442@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-993208442
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Agreed, just dropping the upstream default config in place should be a relatively safe starting point. If you don't mind, could you also change the pipewire module to have an enum for enabling one of the two session managers instead of separate enables for both? Ideally we wouldn't even have publicly visible enable options for the session managers.

The upstream config is like 2000 lines of Lua, and it's not really intended to be _modified_, it's more likely you're going to write your own scripts on top of it.
