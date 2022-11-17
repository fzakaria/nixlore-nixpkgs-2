From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonRelaxDepsHook removes executable bit
Date: Thu, 17 Nov 2022 15:55:35 +0000
Message-ID: <201184.c1318846104@nixpkgs.nixlore.dev>
In-Reply-To: <201184@nixpkgs.nixlore.dev>
References: <201184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201184#issuecomment-1318846104
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this only happens with `scripts` being added and not `entry_points`. Note there are several permissions-related issues with the https://github.com/pypa/wheel/ project.
