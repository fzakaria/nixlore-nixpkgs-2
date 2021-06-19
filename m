From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.udev.extraHwdb rules that worked on NixOS 20.09 no longer work on 21.05
Date: Sat, 19 Jun 2021 10:10:56 +0000
Message-ID: <127443.c864385914@nixpkgs.nixlore.dev>
In-Reply-To: <127443@nixpkgs.nixlore.dev>
References: <127443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127443#issuecomment-864385914
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we could automate a check "keys have been swapped" it would be easy to run a bisect and find the culprit.
`xorg.xev` could probably do it, I don't know if the `hwdb` method works in a qemu VM, though.
