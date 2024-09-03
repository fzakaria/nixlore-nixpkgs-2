From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enkei: init at 0.9.3
Date: Tue, 03 Sep 2024 17:02:06 +0000
Message-ID: <233095.r2278004277@nixpkgs.nixlore.dev>
In-Reply-To: <233095@nixpkgs.nixlore.dev>
References: <233095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233095#pullrequestreview-2278004277
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Removed `libs` from `nativeBuildInputs`, switched to `cargoHash` because vendoring lockfiles is bad for the git repo size, formatted with nixfmt, moved to `by-name`

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
