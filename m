From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Sun, 18 Aug 2024 17:14:59 +0000
Message-ID: <260670.c2295330382@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-2295330382
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've misunderstood this bug a bit .. I'm still having problems with buildbot (which uses LoadCredential) in 24.05, trying to run directly in an lxc container in incus (with incus running on non-nixos.) ` /run/systemd/system/service.d/zzz-lxc-service.conf` gets created now (note in `/run` not `/etc`) and still disables LoadCredential. Should this have been fixed, or did we only fix the NixOS part of this problem?
