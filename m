From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bad Magic bug running nixos-sd-image-21.05pre279095.31e9d07ed15-aarch64-linux.img onto a Raspberry PI 4
Date: Mon, 10 May 2021 18:46:12 +0000
Message-ID: <118518.c837130210@nixpkgs.nixlore.dev>
In-Reply-To: <118518@nixpkgs.nixlore.dev>
References: <118518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118518#issuecomment-837130210
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as 5.4 isn't used by the generic SD images anymore.

The important part was "Failed to load [...]/broadcom/bcm2711-rpi-4-b.dtb", which was because kernel 5.4 didn't support the Raspberry Pi 4. Now the default kernel is 5.10, and has been verified to work.

If you have any other issues with the generic SD image, please open a new issue describing the exact issue. What you did here with the photo is good enough. It would heavily surprise me that any new issue is related to this one.
