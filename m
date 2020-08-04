From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdm: 3.34.1 -> 3.36.3
Date: Tue, 04 Aug 2020 13:27:56 +0000
Message-ID: <94656.c668596770@nixpkgs.nixlore.dev>
In-Reply-To: <94656@nixpkgs.nixlore.dev>
References: <94656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94656#issuecomment-668596770
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we actually have `plymouth` on `PATH`? If yes, we should stop passing it to `substituteAll` in the GDM expression.
