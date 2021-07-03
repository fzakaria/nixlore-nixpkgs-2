From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPIO only accessible as root on Raspberry Pi (4)
Date: Sat, 03 Jul 2021 10:39:36 +0000
Message-ID: <91219.c873385574@nixpkgs.nixlore.dev>
In-Reply-To: <91219@nixpkgs.nixlore.dev>
References: <91219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91219#issuecomment-873385574
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this. This works as intended - if these GPIO ports should be accessible for users other than root, an udev rule is the right way to get access.
