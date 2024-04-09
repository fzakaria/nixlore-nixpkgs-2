From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 09 Apr 2024 18:36:44 +0000
Message-ID: <230623.c2045847599@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2045847599
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also curious about the `fakeroot` usage. wazuh, in principle, needs root access for many of it's operations, I would assume. Looking at the Debian docs, looks like `fakeroot` is useful for package builds when, for example, one would need to package files with root ownership. If we're installing with `fakeroot`, it sounds like the `make install` call is deviating away from the Nix environment. Would this interfere with wazuh being installed incorrectly (wrong location, wrong permissions, etc.)?
