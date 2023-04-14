From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oomd: monitor some slices by default
Date: Fri, 14 Apr 2023 06:39:28 +0000
Message-ID: <225747.c1508002911@nixpkgs.nixlore.dev>
In-Reply-To: <225747@nixpkgs.nixlore.dev>
References: <225747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225747#issuecomment-1508002911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does it behave on Fedora for these DEs? Do they come with instructions to disable they by-default-being-on behaviour, or do they enable it only when KDE or GNOME are enabled?

If this is an unconditional default in Fedora, these DEs behaving problematic in OOM situations won't be a limited to NixOS problem, and these DEs will eventually support it. It's something they need to fix, and if we can't reliably do this automatically, I'd rather leave changing your system config to accommodate the chosen DE to the user, and mention it in the release notes.

Edit: that's the change proposal, and it's enabled unconditionally, no matter what DE is used: https://fedoraproject.org/wiki/Changes/EnableSystemdOomd
