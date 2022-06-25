From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport staging-22.05] treewide: enable strictDeps in bootstrap packages
Date: Sat, 25 Jun 2022 16:19:08 +0000
Message-ID: <174508.c1166318669@nixpkgs.nixlore.dev>
In-Reply-To: <174508@nixpkgs.nixlore.dev>
References: <174508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174508#issuecomment-1166318669
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is off the hook - the coreutils 9.1 bump looks like the culprit.

Though I do question the usefulness of backporting this vs. the risks of subtle breakage. It seems to me something that's mostly useful for ongoing development, but as the stable branch deliberately doesn't see much continued development :shrug:
