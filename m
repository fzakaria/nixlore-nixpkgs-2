From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime: usb blaster support
Date: Sat, 05 Feb 2022 09:11:50 +0000
Message-ID: <156843.r873914778@nixpkgs.nixlore.dev>
In-Reply-To: <156843@nixpkgs.nixlore.dev>
References: <156843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156843#pullrequestreview-873914778
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like this effort, but I'd prefer the udev rules to be a bit more restrictive than `MODE="666"`, as described in the comment. Can you see if some alternative suggestions work?
