From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: add options for better roaming
Date: Mon, 05 Apr 2021 21:56:11 +0000
Message-ID: <118583.c813673547@nixpkgs.nixlore.dev>
In-Reply-To: <118583@nixpkgs.nixlore.dev>
References: <118583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118583#issuecomment-813673547
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. We had a related debate here in #113716. As @Ma27 figured out, it may be problematic to always use `/etc/wpa_supplicant.conf` as `SAVE_CONFIG` command of `wpa_supplicant` overwrites this file.
