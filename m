From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glimpse fails to launch: "GEGL operation missing"
Date: Tue, 03 Aug 2021 22:38:49 +0000
Message-ID: <132405.c892212071@nixpkgs.nixlore.dev>
In-Reply-To: <132405@nixpkgs.nixlore.dev>
References: <132405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132405#issuecomment-892212071
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Gimp is not affected, as they got it [fixed](https://gitlab.gnome.org/GNOME/gimp/-/commit/f83fd22c4b8701ffc4ce14383e5e22756a4bce04). Glimpse didn't receive that fix, and it won't in the foreseeable future as the project [seems to be on hold](https://glimpse-editor.org/posts/a-project-on-hiatus/).
