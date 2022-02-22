From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_41_=E2=86=92_42?=
Date: Tue, 22 Feb 2022 09:17:10 +0000
Message-ID: <160343.c1047582728@nixpkgs.nixlore.dev>
In-Reply-To: <160343@nixpkgs.nixlore.dev>
References: <160343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1047582728
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(https://github.com/NixOS/nixpkgs/pull/160343#issuecomment-1042476637)

I find myself not that sure with what is changed in gnome-bluetooth. May I ask will `bluetooth-sendto <file>` still expected to work on non-GNOME DEs? If not it will likely also [affect Pantheon](https://github.com/elementary/gnome-bluetooth-contract/blob/8dcd4d03dc7a7d487980fd8bc95af985dc4fff5c/io.elementary.contracter.gnome-bluetooth.contract#L6). I actually check-picked the gnome-bluetooth, libadwaita and upower update here and rebuild my laptop, and the following window no longer shows for me when I try the contractor:

https://user-images.githubusercontent.com/20080233/155099775-7322f055-daa3-4974-8644-56bdcc2c180e.png
