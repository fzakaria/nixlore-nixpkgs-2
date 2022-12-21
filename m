From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape won't run, can't load libpoppler.
Date: Wed, 21 Dec 2022 19:10:48 +0000
Message-ID: <207117.c1361943689@nixpkgs.nixlore.dev>
In-Reply-To: <207117@nixpkgs.nixlore.dev>
References: <207117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207117#issuecomment-1361943689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No. Nix packages should be self-contained, listing paths to libraries in `DT_RUNPATH` entry in ELF. Some environment variables like `LD_LIBRARY_PATH` can interfere with that.
