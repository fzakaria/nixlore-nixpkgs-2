From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.langchain: 0.0.216 -> 0.0.218
Date: Wed, 28 Jun 2023 15:18:57 +0000
Message-ID: <240343.c1611636749@nixpkgs.nixlore.dev>
In-Reply-To: <240343@nixpkgs.nixlore.dev>
References: <240343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240343#issuecomment-1611636749
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kindly use `python310Packages.langchain`  going forward while python310 is the default. Otherwise, ofBorg will not build the package by itself.

https://github.com/NixOS/ofborg/issues/577

@ofborg build python310.pkgs.langchain
@ofborg build python311.pkgs.langchain
