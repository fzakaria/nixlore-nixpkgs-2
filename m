From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python310Packages.notebook` build failure on x86_64-linux as of `2da37482`
Date: Sun, 15 Jan 2023 08:28:40 +0000
Message-ID: <210793.c1383087827@nixpkgs.nixlore.dev>
In-Reply-To: <210793@nixpkgs.nixlore.dev>
References: <210793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210793#issuecomment-1383087827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package likely moved away frok setup.py to a pyproject build. Try setting the format.
