From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: add glib-networking and gstreamer as dependancies (for environment variable)
Date: Sat, 05 Dec 2020 03:56:49 +0000
Message-ID: <101477.c739118837@nixpkgs.nixlore.dev>
In-Reply-To: <101477@nixpkgs.nixlore.dev>
References: <101477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101477#issuecomment-739118837
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the radio plugin come with `plasma-workspace`, or is it a separate add-on?

> It use qtmultimediaplayer, who need gstreamer plugins and glib-networking as runtime dependancies.

Why not add these as dependencies of `qtmultimedia` then?
