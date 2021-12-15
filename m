From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Wed, 15 Dec 2021 15:43:04 +0000
Message-ID: <150548.c994914118@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-994914118
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, it *could* still be more explicit about the `enable` options specifically being the problem, especially if one simply enables wireplumber and moves on. Right now it complains about `services.pipewire.sessionManager.package` which doesn't make it immediately obvious that you have to disable `services.pipewire.media-session.enable` which defaults to enabled.
