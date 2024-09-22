From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staging-next 2023-06-02/coreutils-9.3 broke all builds on nfs for me
Date: Sun, 22 Sep 2024 09:52:54 +0000
Message-ID: <244331.c2366454464@nixpkgs.nixlore.dev>
In-Reply-To: <244331@nixpkgs.nixlore.dev>
References: <244331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244331#issuecomment-2366454464
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around the issue by doing the cardinal sin of modifying the nix store directly so the version of coreutils used is actually an older one. This needs to be re-applied on every coreutils upgrade.

Which coreutils version are you using? I thought it would have been fixed in 9.4. I can't really test anymore since my nix-on-NFS use case disappeared.
