From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.92.1 -> 1.93.0
Date: Tue, 26 Sep 2023 17:09:14 +0000
Message-ID: <257469.c1735953611@nixpkgs.nixlore.dev>
In-Reply-To: <257469@nixpkgs.nixlore.dev>
References: <257469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257469#issuecomment-1735953611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just unpin that, see https://github.com/matrix-org/synapse/blob/develop/pyproject.toml#L184 because pillow is a mass rebuild
