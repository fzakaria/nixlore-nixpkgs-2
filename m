From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
Date: Thu, 07 Dec 2023 19:33:51 +0000
Message-ID: <254807.c1845982291@nixpkgs.nixlore.dev>
In-Reply-To: <254807@nixpkgs.nixlore.dev>
References: <254807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254807#issuecomment-1845982291
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question about [installation-device.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/profiles/installation-device.nix#L107). how would you suggest to not get the warning all the times?

is this something we should fix? is this intentional?

For me having this enabled on a installation device make sense, but having this setup to report errors does not.
