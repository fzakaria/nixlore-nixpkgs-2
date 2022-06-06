From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-22.05.538.d9794b04bff: gst-plugins-good-1.20.1 fails to build with 'moc-qt5 moc' not found
Date: Mon, 06 Jun 2022 01:10:40 +0000
Message-ID: <176482.c1146933202@nixpkgs.nixlore.dev>
In-Reply-To: <176482@nixpkgs.nixlore.dev>
References: <176482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176482#issuecomment-1146933202
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `nheko` wants `(gst-plugins-good.override { qt5Support = true; })`, should be fixed by https://github.com/NixOS/nixpkgs/pull/176294.
