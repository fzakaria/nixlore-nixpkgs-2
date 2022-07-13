From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffcast: fix cross-compilation
Date: Wed, 13 Jul 2022 05:47:19 +0000
Message-ID: <178351.c1182792253@nixpkgs.nixlore.dev>
In-Reply-To: <178351@nixpkgs.nixlore.dev>
References: <178351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178351#issuecomment-1182792253
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, I overlooked that .ffcast-wrapped has #!/bin/bash in it's script. You need to add bash to buildInputs to ensure the shebang is properly rewritten.
