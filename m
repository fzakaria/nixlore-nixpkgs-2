From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Sun, 04 Apr 2021 10:15:54 +0000
Message-ID: <105560.c813008020@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-813008020
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another idea I have to improve the roaming is to add option like `networking.wireless.scanOnLowSignal`, which configures a network scan when the signal drops below -70. This drastically improves the roaming, because by default wpa_supplicant only rescan when the signal is lost.

Thank you! Those changes make sense. I'll try them out too since I experience these issues a lot. Your proposed enhancements sound fantastic!
