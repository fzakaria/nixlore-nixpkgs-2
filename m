From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.8 -> 252.1
Date: Wed, 14 Dec 2022 13:50:40 +0000
Message-ID: <201558.c1351393541@nixpkgs.nixlore.dev>
In-Reply-To: <201558@nixpkgs.nixlore.dev>
References: <201558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201558#issuecomment-1351393541
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexshpilkin I think I ran into the same / a very similar issue when booting an aarch64 VM (ran by UTM) on a M2 Macbook.

In my case, I got a red "Error getting loaded image path: ?" since updating sd-boot.

I'll check if using 252.3 solves this, but the rebuild might take a while…
