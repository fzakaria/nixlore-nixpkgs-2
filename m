From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Mon, 30 May 2022 00:59:26 +0000
Message-ID: <175128.rc884352507@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884327109@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884327109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884352507
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -1,30 +1,147 @@
> [...]
> +     data is still on the disk!
> +     :::
> +
> +8.   Check the choices you made in the "Summary" and click "Install".
> +
> +     ::: {.note}
> +     The install takes about 15 minutes. The time varies based on the selected
> +     desktop, internet speed and disk write speed.

it can take 8 minutes, it can take 10 minutes and it can take also 14 minutes, from my tests. but i have high-end hardware (nvme SSD) and gigabit internet, so i have choosen a higher number. if it's even faster, the user will be happy, but when it takes longer than this estimate, they might be unhappy. it says "takes **about** 15 minutes", so it's clear that it is not an exact value

i don't mentioned USB flash drive read speed and processor / memory speed, as it is not that relevant (install is mostly from internet and not much from usb drive i think). the section does not have to get so long
