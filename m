From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radarr: 0.2.0.1504 -> 3.0.2.4552
Date: Tue, 16 Mar 2021 16:40:44 +0000
Message-ID: <115938.c800424440@nixpkgs.nixlore.dev>
In-Reply-To: <115938@nixpkgs.nixlore.dev>
References: <115938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115938#issuecomment-800424440
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up using `updateScript`. The NuGet made building from source complicated and I found it easier to create a script.
I looked up how other packages are using it, and came up with this. I am not entirely sure if it's working as I couldn't test this part `currentVersion=$(nix eval --raw '(with import ../../.. {}; radarr.version)')`.

I also tested the mono build, it's working for now, but same with Jackett there is a persistent deprecation warning.
