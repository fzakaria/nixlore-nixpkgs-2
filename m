From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iproute: 5.8.0 -> 5.9.0
Date: Tue, 03 Nov 2020 11:47:21 +0000
Message-ID: <102475.c721068726@nixpkgs.nixlore.dev>
In-Reply-To: <102475@nixpkgs.nixlore.dev>
References: <102475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102475#issuecomment-721068726
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, forgot to update my comment, it seems to be due to https://github.com/NixOS/nixpkgs/pull/101207#issuecomment-716207420. Basically: Staging was accidentally merged into master, the merge commit was than reverted, and that revert is also in staging now. So both master and staging contain 01ec8c0999449ec9b44c002cf91541186aab7e06 but the actual patch was reverted. So until https://github.com/NixOS/nixpkgs/pull/101207 is merged that is unfortunately a bit of a problem :o
