From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Mon, 08 Mar 2021 20:40:55 +0000
Message-ID: <115246.c793061267@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-793061267
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recursing into these attribute sets is a very good thing. Building them all on hydra seems like a waste. What you can do is to set the `meta.hydraPlatforms` attribute to the empty list (except maybe for the default `ocamlPackages` set).
