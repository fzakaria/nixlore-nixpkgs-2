From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Sat, 24 Apr 2021 11:01:23 +0000
Message-ID: <120344.c826075339@nixpkgs.nixlore.dev>
In-Reply-To: <120344@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#issuecomment-826075339
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But for NixOS master, I think we should definitely remove the 10.5 variant, it should also simplify some things in this PR.

That would indeed simplify the build scripts a fair bit :smile:

I would then just add the from-source build for the "latest" jellyfin and leave the 10.5 as-is (for now).
