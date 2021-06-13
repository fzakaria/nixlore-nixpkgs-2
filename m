From: "polygon" <polygon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Flowblade
Date: Sun, 13 Jun 2021 11:46:57 +0000
Message-ID: <126569.c860197714@nixpkgs.nixlore.dev>
In-Reply-To: <126569@nixpkgs.nixlore.dev>
References: <126569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126569#issuecomment-860197714
X-GitHub-Login: polygon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed frei0r plugin detection and added jackrack/ladspa support to mlt so that ladspa plugins are now also supported. Also added `ladspaPlugins` dependency to flowblade so that the plugins are actually found.

Could you please try again if the missing plugins are fixed for you?
