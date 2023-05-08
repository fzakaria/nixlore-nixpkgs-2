From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hostapd: rewrite to support multi-AP, WiFi 6, password from file, and more
Date: Mon, 08 May 2023 18:00:27 +0000
Message-ID: <222536.c1538802088@nixpkgs.nixlore.dev>
In-Reply-To: <222536@nixpkgs.nixlore.dev>
References: <222536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222536#issuecomment-1538802088
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, I believe we should cut on the scope and do a follow up for BSSID, don't you think so?

Yeah, I just looked at it again and you are absolutely right. This is going to take quite some effort to implement correctly. To make multiple BSS usable right now I'll just expose the bssid option directly for the time being and cut it there. Actually let me do that now.
