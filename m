From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixVersion.nix_{2_6,2_7,2_8,2_9}: remove
Date: Mon, 05 Dec 2022 10:41:59 +0000
Message-ID: <204481.c1337115414@nixpkgs.nixlore.dev>
In-Reply-To: <204481@nixpkgs.nixlore.dev>
References: <204481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204481#issuecomment-1337115414
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build packagekit


(This will block the channel via the gnome test. It should build with latest nix with https://github.com/PackageKit/PackageKit/pull/551, but I will probably suggest that we disable the nix backend by default since nobody actually have time to investigate [the rw issue](https://github.com/NixOS/nixpkgs/issues/177946) :upside_down_face:)
