From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.stringext: 1.4.0 -> 1.6.0
Date: Tue, 29 Jun 2021 09:51:26 +0000
Message-ID: <128598.r694823282@nixpkgs.nixlore.dev>
In-Reply-To: <128598@nixpkgs.nixlore.dev>
References: <128598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128598#pullrequestreview-694823282
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also please remove the `meta.platforms` attribute: it is set by `buildDunePackage`.
