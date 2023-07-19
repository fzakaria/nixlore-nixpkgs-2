From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking Issue: Intel MIPI/IPU6 webcam-support
Date: Wed, 19 Jul 2023 16:39:47 +0000
Message-ID: <225743.c1642414178@nixpkgs.nixlore.dev>
In-Reply-To: <225743@nixpkgs.nixlore.dev>
References: <225743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225743#issuecomment-1642414178
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compilation of ipu6 related packages is broken on latest `nixos-unstable-small` (I suppose due to a stdenv compiler upgrade but didn't check). Fixed in https://github.com/NixOS/nixpkgs/pull/244378.
