From: "ReplayCoding" <ReplayCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome web (epiphany) on gtk4 from source build fails
Date: Wed, 20 Apr 2022 17:28:03 +0000
Message-ID: <169339.c1104217206@nixpkgs.nixlore.dev>
In-Reply-To: <169339@nixpkgs.nixlore.dev>
References: <169339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169339#issuecomment-1104217206
X-GitHub-Login: ReplayCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to set the version (below the pname): `version = "whatever";`. You probably also want to use a commit hash in fetchurl: `src = "https://gitlab.gnome.org/GNOME/gcr/-/archive/5924eced679b3a2caea2fd4637e52b85c85f6f0c/gcr-5924eced679b3a2caea2fd4637e52b85c85f6f0c.tar";`
