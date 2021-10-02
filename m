From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.ksysguard: remove if !allowAliases
Date: Sat, 02 Oct 2021 20:24:04 +0000
Message-ID: <138395.c932815793@nixpkgs.nixlore.dev>
In-Reply-To: <138395@nixpkgs.nixlore.dev>
References: <138395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138395#issuecomment-932815793
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That the name "allow" means "throw an error" is worse than useless, but that's not your fault. :frowning:

To be fair, this applies to all aliases (with most of them defined in `pkgs/top-level/aliases.nix`) where a lot of them point to a different attribute (i.e. a backwards-compat alias for a renamed package attribute), however some aliases indicate a full removal where an error is thrown.

What I'm trying to say is: yes, the naming is in this case unfortunate, but since most of the aliases point to a different package, there's a reason behind the naming :)
