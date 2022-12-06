From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] matrix-synapse: 1.72.0 -> 1.73.0
Date: Tue, 06 Dec 2022 17:32:19 +0000
Message-ID: <204827.c1339730935@nixpkgs.nixlore.dev>
In-Reply-To: <204827@nixpkgs.nixlore.dev>
References: <204827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204827#issuecomment-1339730935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on x86_64-linux and aarch64-linux. The rust bits fail to link on x86_64-darwin because it misses `libiconv`.
