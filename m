From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove usage pytest black
Date: Tue, 29 Mar 2022 13:20:00 +0000
Message-ID: <166246.c1081863067@nixpkgs.nixlore.dev>
In-Reply-To: <166246@nixpkgs.nixlore.dev>
References: <166246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166246#issuecomment-1081863067
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we establish some guidelines for packaging Python applications? For example:
- Run tests, unless they depend on network or timing
- Don't run black
- Don't run flake8 (not sure)
- Don't run mypy (not sure)
- etc?
