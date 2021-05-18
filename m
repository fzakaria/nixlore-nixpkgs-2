From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybind11: drop
Date: Tue, 18 May 2021 08:02:00 +0000
Message-ID: <123008.c842950020@nixpkgs.nixlore.dev>
In-Reply-To: <123008@nixpkgs.nixlore.dev>
References: <123008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123008#issuecomment-842950020
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package contains a script called `pybind11-config`. Is this needed at the top level?

No. If you add `python3.pkgs.pybind11` to `nativeBuildInputs` the script will also be available.
