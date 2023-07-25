From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-ea: 3702 -> 3783, yuzu-mainline: 1475 -> 1513
Date: Tue, 25 Jul 2023 12:32:16 +0000
Message-ID: <243777.c1649749761@nixpkgs.nixlore.dev>
In-Reply-To: <243777@nixpkgs.nixlore.dev>
References: <243777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243777#issuecomment-1649749761
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO as the dependency on latest commits of Vulkan is not real we shouldn't keep having to update it just for the sake of yuzu. Yuzu builds and runs with the stable SDK (I tested the EA locally before pushing the pr), so it's less work if we just update the SDK when there is a new stable (blessed) release.
