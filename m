From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tabnine: fix build
Date: Thu, 01 Oct 2020 19:16:38 +0000
Message-ID: <99312.c702343921@nixpkgs.nixlore.dev>
In-Reply-To: <99312@nixpkgs.nixlore.dev>
References: <99312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99312#issuecomment-702343921
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

your nix-store should be read-only. chmod'ing another store path should fail
