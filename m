From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings: Hangs when clicking "Applications"
Date: Tue, 12 Apr 2022 22:50:52 +0000
Message-ID: <168419.c1097309862@nixpkgs.nixlore.dev>
In-Reply-To: <168419@nixpkgs.nixlore.dev>
References: <168419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168419#issuecomment-1097309862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We will need to backport [GTK patch](https://gitlab.gnome.org/GNOME/gtk/-/commit/01b91c1ba3478499f3d679dd8b4eb0b094e7b58b), see https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/1732.
