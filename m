From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X-server crashes on updating xrandr config using muxless nvidia card with external screen
Date: Thu, 11 Jul 2024 10:16:46 +0000
Message-ID: <199024.c2222557297@nixpkgs.nixlore.dev>
In-Reply-To: <199024@nixpkgs.nixlore.dev>
References: <199024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199024#issuecomment-2222557297
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah then nouveau and NVK should work fine for you. Performance is still at 60%ish from what I tested but for normal usage it should be good. Do make sure to run Mesa master and latest Linux. I get random segfault in the DRM driver because I have to be on 6.8 due to ZFS.
