From: "oliviacrain" <oliviacrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome.gnome-session: outputs documentation with unreproducible ids
Date: Sat, 30 Dec 2023 18:40:07 +0000
Message-ID: <230281.c1872581404@nixpkgs.nixlore.dev>
In-Reply-To: <230281@nixpkgs.nixlore.dev>
References: <230281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230281#issuecomment-1872581404
X-GitHub-Login: oliviacrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade to [`libxslt 1.1.38`](https://github.com/NixOS/nixpkgs/commit/f4dc0763b8b4010efac145d06aa1b4c8138f9c47) probably fixed this. In the [release notes](https://gitlab.gnome.org/GNOME/libxslt/-/blob/d679f4470df2c79443ff54dbc6bd95afaf4cd876/NEWS#L47-48), it mentions that the `generate-id` function (used by docbook to generate these ids) has been made deterministic.
