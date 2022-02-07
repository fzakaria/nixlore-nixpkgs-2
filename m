From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostapd: 2.9 -> 2.10; wpa_supplicant: 2.9 -> 2.10
Date: Mon, 07 Feb 2022 17:13:21 +0000
Message-ID: <155266.c1031711094@nixpkgs.nixlore.dev>
In-Reply-To: <155266@nixpkgs.nixlore.dev>
References: <155266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155266#issuecomment-1031711094
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I the only one for whom this completely broke wpa_gui? (The program starts but the window is never drawn)

I bisected it to upstream commit `eadfeb0e93748eb396ae62012b92d21a7f533646` (you can clone the repo from http://w1.fi/hostap.git), looking into what's wrong now.
