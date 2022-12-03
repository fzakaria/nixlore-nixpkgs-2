From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 107.0.5304.122 -> 108.0.5359.72
Date: Sat, 03 Dec 2022 11:12:19 +0000
Message-ID: <204093.c1336136837@nixpkgs.nixlore.dev>
In-Reply-To: <204093@nixpkgs.nixlore.dev>
References: <204093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204093#issuecomment-1336136837
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, those warnings can be easy to miss. I usually use `nix-instantiate -A ungoogled-chromium` to catch them during major bumps (since I also missed those warnings in the past).
