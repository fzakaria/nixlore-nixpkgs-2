From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.11] cachix: 1.1 -> 1.3.1
Date: Sat, 18 Mar 2023 12:25:02 +0000
Message-ID: <221167.c1474835970@nixpkgs.nixlore.dev>
In-Reply-To: <221167@nixpkgs.nixlore.dev>
References: <221167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221167#issuecomment-1474835970
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've not quite pinned it down fully, but it appears that `watch-exec` mode _may_ be quitting too early to allow pending uploads to finish.
