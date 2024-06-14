From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: systemd doesn't respect fileSystems.<name>.depends
Date: Fri, 14 Jun 2024 20:56:22 +0000
Message-ID: <217179.c2168752368@nixpkgs.nixlore.dev>
In-Reply-To: <217179@nixpkgs.nixlore.dev>
References: <217179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217179#issuecomment-2168752368
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we even need the `depends` option? I don't think it's particularly useful. The overlay also shouldn't be a concern since https://github.com/NixOS/nixpkgs/pull/286176 anymore.
