From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Backport account rate limit fixes and tmpfile removal
Date: Wed, 03 Mar 2021 15:17:10 +0000
Message-ID: <112145.c789789912@nixpkgs.nixlore.dev>
In-Reply-To: <112145@nixpkgs.nixlore.dev>
References: <112145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-789789912
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We hit this [issue](https://github.com/NixOS/nixpkgs/pull/112145#issuecomment-778777656) too while upgrading to 20.09 (through nixops). Moving `/var/lib/acme` and reboot did work, but still inconvenient.

Also I tried wiping `/var/lib/acme` again after the reboot, and the acme service failed with same error.
