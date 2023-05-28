From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.15.3 -> 0.16.3
Date: Sun, 28 May 2023 05:03:22 +0000
Message-ID: <233615.c1565887885@nixpkgs.nixlore.dev>
In-Reply-To: <233615@nixpkgs.nixlore.dev>
References: <233615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233615#issuecomment-1565887885
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What makes you unsure about the patch? It just removes the update plugin from the example module. To my understanding pocketbase is designed in such a way that this should not result in a problem. This is why the entry file we compile is named example anyway. And removing the update function helps reduce confusion with users thinking this will update the nix package and it will probably fail anyway.
