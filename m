From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPIO only accessible as root on Raspberry Pi (4)
Date: Fri, 01 Jan 2021 18:54:19 +0000
Message-ID: <91219.c753367803@nixpkgs.nixlore.dev>
In-Reply-To: <91219@nixpkgs.nixlore.dev>
References: <91219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91219#issuecomment-753367803
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't consider this a nixpkgs bug, more a deviation from how things look on Raspian. Having a `gpio` group is one way to do this, and it really depends on the individual system configuration.

On ArchlinuxARM, [you also need to add your own udev rule for that](https://gist.github.com/gavinhungry/1ab5b5450e0409765ad8906fcdd69997).

I propose adding some information to the NixOS wiki instead.
