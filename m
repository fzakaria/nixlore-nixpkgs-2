From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: add hyprlandSupport feature flag
Date: Thu, 03 Aug 2023 21:09:23 +0000
Message-ID: <247021.c1664651488@nixpkgs.nixlore.dev>
In-Reply-To: <247021@nixpkgs.nixlore.dev>
References: <247021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247021#issuecomment-1664651488
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be a feature flag in waybar derivation instead (`hyprlandSupport`)? This seems like a lot of duplication for no reason. If you want this to be in a binary cache, you can still add it to all-packages.
