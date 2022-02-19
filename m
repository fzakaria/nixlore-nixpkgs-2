From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: use unique IDs for networks and credentials
Date: Sat, 19 Feb 2022 22:15:43 +0000
Message-ID: <158505.c1046114377@nixpkgs.nixlore.dev>
In-Reply-To: <158505@nixpkgs.nixlore.dev>
References: <158505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158505#issuecomment-1046114377
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems to be caused by `networking.wireless.fallbackToWPA2`. Shouldn't be a problem but you can set that to `false` if you don't need it.
