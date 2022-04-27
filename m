From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling services.hardware.xow breaks
Date: Wed, 27 Apr 2022 01:59:00 +0000
Message-ID: <170373.c1110447243@nixpkgs.nixlore.dev>
In-Reply-To: <170373@nixpkgs.nixlore.dev>
References: <170373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170373#issuecomment-1110447243
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git not found problem is not fatal and the derivation overrides the version info anyway.

Looks like another victim of our stdenv compiler upgrade. Looks like upstream master has a fix for that. Upstream is also orphaned so upgrading the derivation to an unstable revision is going to be needed in the short term and in the long term a replacement should probably be found. I don't have a working controller to test xow with any more so if someone wants to adopt the package, feel free to.
