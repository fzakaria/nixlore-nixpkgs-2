From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlroots, sway: make xwayland optional
Date: Sun, 17 Oct 2021 11:58:33 +0000
Message-ID: <141283.c945101205@nixpkgs.nixlore.dev>
In-Reply-To: <141283@nixpkgs.nixlore.dev>
References: <141283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141283#issuecomment-945101205
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think it's not necessary to test this variant via a NixOS VM test (at least not for now).

I'm also not sure if this PR is even really necessary in the first place as using `xwayland disable` in the configuration seems more convenient (so most people probably use that instead; it's also what I'm using for a few months now) but I also don't mind it since Nix supports such configurability (even though it's still not discoverable, etc.).
