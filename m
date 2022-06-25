From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan apps doesn't work except vkcube
Date: Sat, 25 Jun 2022 22:59:54 +0000
Message-ID: <178539.c1166375069@nixpkgs.nixlore.dev>
In-Reply-To: <178539@nixpkgs.nixlore.dev>
References: <178539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178539#issuecomment-1166375069
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dynamic linking works regardless of `LD_LIBRARY_PATH`, and is how vkcube is working fine above. You're thinking of dynamic *loading*, which is much less robust.
