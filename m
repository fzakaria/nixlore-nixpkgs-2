From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 20 Nov 2024 13:21:28 +0000
Message-ID: <225743.c2488568559@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-2488568559
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I once more updated all packages used for this (locally), and issues are still the same - camera shutdowns shortly after turning it on.. At this point, I guess its either faulty driver or we are not using v4l2-relayd correctly..

I did do a bump in https://github.com/NixOS/nixpkgs/pull/357050, mostly to get it to build with the current kernel. It's still behaving like that for me though.
