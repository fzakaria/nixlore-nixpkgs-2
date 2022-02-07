From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland packages pkgconfig file in both -bin and -dev
Date: Mon, 07 Feb 2022 20:31:05 +0000
Message-ID: <157926.c1031891922@nixpkgs.nixlore.dev>
In-Reply-To: <157926@nixpkgs.nixlore.dev>
References: <157926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157926#issuecomment-1031891922
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Unfortunately I currently lack time/priority to handle this properly based on that information. I assume it should at least be reproducible with [buildFHSUserEnv](https://nixos.org/manual/nixpkgs/stable/#sec-fhs-environments). But the difficult part is to fix it the right way. A good workaround/compromise could be to use an identical pkgconfig file in both outputs. I'm also confused why the output is prefixed with `error:` (normally that's just a warning). It could be specific to Flakes (I'm still not using it). But based on the lack of reports it shouldn't cause much trouble, I assume.
