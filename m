From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bless: fix build with meson 0.61
Date: Mon, 28 Mar 2022 15:50:34 +0000
Message-ID: <166087.c1080821191@nixpkgs.nixlore.dev>
In-Reply-To: <166087@nixpkgs.nixlore.dev>
References: <166087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166087#issuecomment-1080821191
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, why is it replacing `get_option('tests')` with `false` instead of just setting it in `mesonFlags`?
