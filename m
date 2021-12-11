From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Semi-automatic replacement fetchPyPi with fetchFromGitHub
Date: Sat, 11 Dec 2021 15:44:42 +0000
Message-ID: <150251.c991688661@nixpkgs.nixlore.dev>
In-Reply-To: <150251@nixpkgs.nixlore.dev>
References: <150251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150251#issuecomment-991688661
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm opposed to this change. PyPi is the primary way to *distribute* python packages and holds the release tarballs intended for use in packaging. Release Tarballs and version control repositories can differ and we prefer the proper release tarballs in nixpkgs where they exist.

We already do use the GitHub download when tests are missing, but as package-specific workarounds.
