From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.5.7 -> 1.5.12
Date: Wed, 11 Aug 2021 16:15:46 +0000
Message-ID: <133502.c896962146@nixpkgs.nixlore.dev>
In-Reply-To: <133502@nixpkgs.nixlore.dev>
References: <133502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133502#issuecomment-896962146
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > AssertionError: fwupd package lists the following paths in passthru.filesInstalledToEtc that are not contained in /etc: {'pki/fwupd/GPG-KEY-Hughski-Limited'}

I would say "I'm not sure how I missed it", but tbh I don't actually see it in output when building nor when rebuilding my system with this PR cherry-picked? Either way, fixed.
