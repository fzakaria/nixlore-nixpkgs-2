From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Tue, 10 Oct 2023 22:20:26 +0000
Message-ID: <260299.c1756347476@nixpkgs.nixlore.dev>
In-Reply-To: <260299@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#issuecomment-1756347476
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: I chose ``symlinkJoin`` because more than likely for the user whatever documentation they're reading is going to want them to set ``ROCM_PATH``. This is the best way to ensure there are no problems for these user-facing meta packages.

Edit: I also just went ahead and included package lists in case for some reason they are preferable in nixpkgs or the user's configuration, but I still suggest specifying them individually.
