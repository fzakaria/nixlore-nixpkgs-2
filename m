From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm is unconditionally installed, even when the boot.initrd.services.swraid.enable is set to false
Date: Tue, 28 Feb 2023 19:35:33 +0000
Message-ID: <215642.c1448749801@nixpkgs.nixlore.dev>
In-Reply-To: <215642@nixpkgs.nixlore.dev>
References: <215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215642#issuecomment-1448749801
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> boot.initrd.services.swraid.enable = lib.mkForce false

This option is only relevant for the new initr (which is not done iirc). I didnt want to touch more than the initrd because I was afraid of regressions.
