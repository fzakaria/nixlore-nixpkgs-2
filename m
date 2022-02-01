From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-panel: fix wrongly shown version number and remove manual packaging (closes #157005)
Date: Tue, 01 Feb 2022 21:03:03 +0000
Message-ID: <157147.c1027283889@nixpkgs.nixlore.dev>
In-Reply-To: <157147@nixpkgs.nixlore.dev>
References: <157147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157147#issuecomment-1027283889
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how do I test this without setting my branch as package source? Usually, I just create an overlay where I pull my branch and build the packaged with super.callPackage.

I don't understand what exactly you are trying to achieve and how. I usually test packages either in a VM with the PR checked out or with using an overlay that overrides that package.

Alternatively, you can *patch* you `nixpkgs` with the pull request diff (it kind of requires an ugly double import of nixpkgs though lol).
