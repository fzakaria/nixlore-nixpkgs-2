From: "shykes" <shykes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dagger: Package may violate trademark policy
Date: Sat, 14 Oct 2023 23:40:23 +0000
Message-ID: <260848.c1763209048@nixpkgs.nixlore.dev>
In-Reply-To: <260848@nixpkgs.nixlore.dev>
References: <260848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260848#issuecomment-1763209048
X-GitHub-Login: shykes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello 👋 Trademark aside, we recommend not packaging Dagger from source at all, under any name, as we anticipate changes to the upstream build process that will prevent a naive “go build” from working.

As Mark said, we don’t allow using the Dagger name for downstream source packages. This is so that, when a downstream repackager inevitably screws up their custom build, or decides to modify our source while they’re at it, the reputation of our product does not suffer. In order to protect against this, we have no choice but to apply the same rule consistently across all downstream packagers.

Yes, these other source packages you mention are probably in violation too. Now that we’re aware of their existence we will get in touch to let them know as well.

Is it possible for nixpkgs to bundle upstream binary builds? That would allow Nixpkg users to benefit from having a Dagger package, without violating upstream trademark rules.

Happy to discuss further.

Thanks and sorry for being a downer, I appreciate your work Mark!
