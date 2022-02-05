From: "m4dc4p" <m4dc4p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unexpected dependencies when building docker image
Date: Sat, 05 Feb 2022 01:33:52 +0000
Message-ID: <155924.c1030490522@nixpkgs.nixlore.dev>
In-Reply-To: <155924@nixpkgs.nixlore.dev>
References: <155924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155924#issuecomment-1030490522
X-GitHub-Login: m4dc4p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@torgeirsh I also found this issue re-appears if the library uses & imports any data files (by importing the cabal-generated `Paths_<package>` module).
