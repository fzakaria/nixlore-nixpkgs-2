From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: add option to disable systemd support
Date: Sat, 28 May 2022 17:54:27 +0000
Message-ID: <174774.c1140305221@nixpkgs.nixlore.dev>
In-Reply-To: <174774@nixpkgs.nixlore.dev>
References: <174774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174774#issuecomment-1140305221
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also please target staging due to rebuild count

Yeah, this is unfortunate. The rebuild is only because of the additional whitespace in the `postInstall` hook.
