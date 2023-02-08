From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soundfile: Fix build on darwin
Date: Wed, 08 Feb 2023 09:05:10 +0000
Message-ID: <215240.c1422259946@nixpkgs.nixlore.dev>
In-Reply-To: <215240@nixpkgs.nixlore.dev>
References: <215240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215240#issuecomment-1422259946
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the patch is necessary, releasing new version upstream usually takes long time.

We don't need upstream accept the PR to make nixpkgs work. If the problem is fixed in new upstream version, we can simply drop the patch when bumping version in nixpkgs.
