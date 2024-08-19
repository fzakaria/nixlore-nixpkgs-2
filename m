From: "srd424" <srd424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Mon, 19 Aug 2024 14:26:55 +0000
Message-ID: <260670.c2296714992@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-2296714992
X-GitHub-Login: srd424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I think I may have really misunderstood the earlier conversation, apologies! I assumed the nested container stuff applied to actual nesting of full containers, but I guess systemd does a lot with namespaces etc that may also require it (and probably explains the restrictions upstream's generator is enforcing when it's off.) And as you say, nix's sandboxing probably needs it too. I will update my container config later - thank you for the pointer.

**Edit:** yup, that worked, thanks again!
