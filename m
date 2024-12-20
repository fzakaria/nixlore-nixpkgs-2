From: "adamzwakk" <adamzwakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Vuescan
Date: Fri, 20 Dec 2024 15:01:33 +0000
Message-ID: <217996.c2557175383@nixpkgs.nixlore.dev>
In-Reply-To: <217996@nixpkgs.nixlore.dev>
References: <217996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217996#issuecomment-2557175383
X-GitHub-Login: adamzwakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else with the same problem, I ended up installing Distrobox with an Arch Linux container, installed `iscan-plugin-gt-x820` and `vuescan-bin` from AUR, and was able to run it no problem that way and it could detect my scanner fine.

I realize that is totally janky and overbloated for one application, but it works totally fine this way. Though I would want to know why I couldn't just do that directly with NixOS if anyone has ideas.
