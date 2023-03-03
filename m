From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: can't enable `connman`+`wpa_supplicant` due to missing `/etc/wpa_supplicant.conf`
Date: Fri, 03 Mar 2023 11:52:18 +0000
Message-ID: <212347.c1453418129@nixpkgs.nixlore.dev>
In-Reply-To: <212347@nixpkgs.nixlore.dev>
References: <212347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212347#issuecomment-1453418129
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, https://github.com/NixOS/nixpkgs/pull/212685 fixed this issue, but I haven't backported it to 22.11.
It shouldn't be a problem, though, It's just that I didn't have time to do it.
