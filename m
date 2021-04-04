From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 04 Apr 2021 11:58:00 +0000
Message-ID: <105560.c813020751@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-813020751
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, setting `key_mgmt=FT-PSK` results in wpa_supplicant just saying `Successfully initialized wpa_supplicant`, but no connection or anything else happening. Odd.
