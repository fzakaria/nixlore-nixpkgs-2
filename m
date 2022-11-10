From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use HIP/ROCM with Blender on a 5600G
Date: Thu, 10 Nov 2022 06:30:20 +0000
Message-ID: <200467.c1309834596@nixpkgs.nixlore.dev>
In-Reply-To: <200467@nixpkgs.nixlore.dev>
References: <200467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200467#issuecomment-1309834596
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Reading comprehension strikes again...~~
Anyway, I would suggest just adding a ``nixpkgs-unstable`` input to your flake and using blender 3.3.1 in the meantime.
https://github.com/lucasew/nixcfg/blob/586488fb89df3387af0594742b9cede2a72818bd/flake.nix#L59-L61
