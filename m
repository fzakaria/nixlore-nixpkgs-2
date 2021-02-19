From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wpa_supplicant: allow both imperative and declarative networks
Date: Fri, 19 Feb 2021 23:20:43 +0000
Message-ID: <113716.c782444093@nixpkgs.nixlore.dev>
In-Reply-To: <113716@nixpkgs.nixlore.dev>
References: <113716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113716#issuecomment-782444093
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is against declarative nature of the service if config is read from an external file. It may crash if the external file is incorrectly formatted etc. I think this should be solved at `wpa_gui` side not at `wpa_supplicant` side. However I only use wired network, so I am not proficient in wireless configuration.
