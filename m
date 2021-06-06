From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos/wireless: make wireless.interfaces mandatory
Date: Sun, 06 Jun 2021 17:19:52 +0000
Message-ID: <125917.c855432208@nixpkgs.nixlore.dev>
In-Reply-To: <125917@nixpkgs.nixlore.dev>
References: <125917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-855432208
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately yes, without specifying an interface it's possible for the `wpa_supplicant` service to fail to start at boot, leaving the system without network. I failed to fix this before the 21.05 release date, sorry.
