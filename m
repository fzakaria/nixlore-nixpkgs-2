From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rizin: 0.4.0 -> 0.4.1
Date: Sat, 17 Sep 2022 00:50:37 +0000
Message-ID: <191582.c1249963323@nixpkgs.nixlore.dev>
In-Reply-To: <191582@nixpkgs.nixlore.dev>
References: <191582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191582#issuecomment-1249963323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, they just should use `find_program('python3')` here: https://github.com/rizinorg/rizin/blob/6e3435500cc4c65789ffc585a0fddbd952801f28/meson.build#L12
