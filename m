From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: init at 0.8.0
Date: Mon, 13 Dec 2021 15:12:15 +0000
Message-ID: <138940.c992577112@nixpkgs.nixlore.dev>
In-Reply-To: <138940@nixpkgs.nixlore.dev>
References: <138940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138940#issuecomment-992577112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broadway is necessary dependency – it is used for rendering the designed interface. And I think it should not be that hard – just move `broadwayd` (only on GTK 4 by the way, GTK3 does not have a separate binary) to a new output in `postInstall`. I just have not gotten to doing it yet.

The path to the `gtk4.dev` is baked into the program using a wrapper so adding `cambalache.dev` output would do nothing.
