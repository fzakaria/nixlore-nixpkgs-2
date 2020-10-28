From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cinnamon crashes and breaks when launching "Virtual keyboard"
Date: Wed, 28 Oct 2020 19:16:33 +0000
Message-ID: <101881.c718152515@nixpkgs.nixlore.dev>
In-Reply-To: <101881@nixpkgs.nixlore.dev>
References: <101881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101881#issuecomment-718152515
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is `libnotify`. Be sure to on the source code to always run a `rg gi.repository` to see what namespaces are imported. From there you track where those typelibs come from to determine the dependencies that belong in `buildInputs`
