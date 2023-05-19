From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-openconnect: 1.2.8 -> 1.2.10
Date: Fri, 19 May 2023 12:36:18 +0000
Message-ID: <232649.c1554510522@nixpkgs.nixlore.dev>
In-Reply-To: <232649@nixpkgs.nixlore.dev>
References: <232649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232649#issuecomment-1554510522
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-tested with the changes I just pushed. I can't test SSO login, but using it for an AnyConnect VPN with a custom user agent works, GNOME settings displays stuff correctly as well. GNOME settings has one small issue though (which it has previously also had for me): The Apply button doesn't close the VPN specific settings, though it does save the changes. Somethings a bit broken there
