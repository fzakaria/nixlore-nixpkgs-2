From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontforge: Apply patch to avoid segfault.
Date: Wed, 11 Aug 2021 15:49:17 +0000
Message-ID: <133490.r727658066@nixpkgs.nixlore.dev>
In-Reply-To: <133490@nixpkgs.nixlore.dev>
References: <133490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133490#pullrequestreview-727658066
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah rebuilding everything is pretty much impossible with fontforge. What I test is that `fontforge` and `fontforge-gtk` both build. Everything else needs to be checked with the staging Hydra job.

Reviewed-by: erictapen <erictapen@users.noreply.github.com>
