From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mlxbf-bootimages: init at 4.0.3-12704
Date: Mon, 22 May 2023 12:46:49 +0000
Message-ID: <233387.c1557158265@nixpkgs.nixlore.dev>
In-Reply-To: <233387@nixpkgs.nixlore.dev>
References: <233387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233387#issuecomment-1557158265
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No it works because fetchFromGitHub depends really on the sha256, not on the name of the repo.

`┃        > trying https://linux.mellanox.com/public/repo/bluefield/12679/bootimages/prod/mlxbf-bootimages-signed_4.0.2-12679_arm64.deb`
is not the good URL

Try it on another machine or kill the tarball of the source code and OBSERVE
