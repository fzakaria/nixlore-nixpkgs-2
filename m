From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Mon, 06 Dec 2021 06:49:32 +0000
Message-ID: <148550.c986487015@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-986487015
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be useful to probably add a `blenderWithCuda` package with a newer cudatoolkit? And/or update the default cudatoolkit alltogether by that matter?

Indeed, blender 3.0 requires cudatoolkit 11.1 or later as it says on the wiki.
