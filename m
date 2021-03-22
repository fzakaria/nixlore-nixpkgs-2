From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Mon, 22 Mar 2021 14:03:20 +0000
Message-ID: <115652.c804087394@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-804087394
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've bisected this to `a28a5905b0fb6d84e02e45ae77cc450dea1494d1` as the first bad commit in `linux-firmware`, and can confirm that current master branch (`3568f962908cd9be9128de5cb732f4f58880a41f`) is also still broken.

This seems to be an upstream issue, but I'm not sure where to report this further. Any help would be appreciated.
