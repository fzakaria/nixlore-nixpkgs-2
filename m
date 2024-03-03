From: "shadeyg56" <shadeyg56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] auto-cpufreq: 1.9.9 -> 2.2.0
Date: Sun, 03 Mar 2024 22:44:08 +0000
Message-ID: <258684.c1975384193@nixpkgs.nixlore.dev>
In-Reply-To: <258684@nixpkgs.nixlore.dev>
References: <258684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258684#issuecomment-1975384193
X-GitHub-Login: shadeyg56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. It builds the package on my system, but I assume it can't be installed because in this Nix package, we have patched out the `requests` package which is expected in the projects `pyproject.toml` file.
