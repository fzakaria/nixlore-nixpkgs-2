From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.installer.*: increase RAM for the VM
Date: Sun, 15 Jan 2023 14:19:54 +0000
Message-ID: <210919.c1383162970@nixpkgs.nixlore.dev>
In-Reply-To: <210919@nixpkgs.nixlore.dev>
References: <210919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210919#issuecomment-1383162970
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it does, but does the test have to build it? the manual should already be tested elsewhere, not sure the overhead is worth it here (especially if it makes tests fail by ram exhaustion)
