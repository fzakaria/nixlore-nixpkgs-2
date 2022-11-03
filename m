From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbStorage: init
Date: Thu, 03 Nov 2022 19:58:11 +0000
Message-ID: <185688.c1302599779@nixpkgs.nixlore.dev>
In-Reply-To: <185688@nixpkgs.nixlore.dev>
References: <185688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185688#issuecomment-1302599779
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There should be no downsides. This is a probable miscommunication between `libata` and `usb-storage` maintainers. Beacuse `libata` enables `manage_start_stop` by default for internal drives.
