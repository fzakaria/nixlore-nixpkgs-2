From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jaxlibWithCuda: init at 0.1.75
Date: Fri, 28 Jan 2022 08:23:58 +0000
Message-ID: <157055.c1023988059@nixpkgs.nixlore.dev>
In-Reply-To: <157055@nixpkgs.nixlore.dev>
References: <157055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157055#issuecomment-1023988059
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  By adding jaxlibWithCuda to python packages, cache.nixos.org should be able to provide builds for users, freeing them from having to run a very time consuming and expensive build for themselves locally.

Hydra won't build it because of the unfree cudatoolkit.
