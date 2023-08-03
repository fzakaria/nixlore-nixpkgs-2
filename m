From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: {28,29.1-rc1} -> 29.1
Date: Thu, 03 Aug 2023 21:24:36 +0000
Message-ID: <246203.c1664665983@nixpkgs.nixlore.dev>
In-Reply-To: <246203@nixpkgs.nixlore.dev>
References: <246203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1664665983
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis, see your own suggestion: https://github.com/NixOS/nixpkgs/pull/246169#issuecomment-1657121385
I think it would be better to separate this PR into two:
- The version bump to 29.1, which can then be immediately backported to `nixos-23.05`
- The promotion of emacs 29.1 flavors as the default one (and possibly the doc changes), which only applies to `unstable`

(I'm concerned that otherwise, the users of `nixos-23.05` will be stuck with emacs 29.1-rc1, lest another PR is especifically created for that bump, which seems like a double effort to me).
