From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.setuptools-git-versioning: init at 1.13.5
Date: Thu, 10 Aug 2023 02:37:59 +0000
Message-ID: <248019.c1672463695@nixpkgs.nixlore.dev>
In-Reply-To: <248019@nixpkgs.nixlore.dev>
References: <248019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248019#issuecomment-1672463695
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it uses `toml` in tests to write, which is not in the Python 3.11 standard library. So we've got to add the dependency in our derivation. I will get to it sometime soon. I'm building the whole bootstrap right now from staging.
