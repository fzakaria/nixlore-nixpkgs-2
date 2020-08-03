From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons missing from Inkscape
Date: Mon, 03 Aug 2020 15:18:05 +0000
Message-ID: <94080.c668080738@nixpkgs.nixlore.dev>
In-Reply-To: <94080@nixpkgs.nixlore.dev>
References: <94080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94080#issuecomment-668080738
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it seems the `strictDeps` break gdk-pixbuf setup hook too, so https://github.com/NixOS/nixpkgs/pull/68287 is not sufficient. If someone is able to test adding `gdk-pixbuf` to 20.03 as mentioned in https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-653793890, feel free to open a PR.
