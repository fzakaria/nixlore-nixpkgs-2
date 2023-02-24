From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: run toString on lists in env to allow lists in env
Date: Fri, 24 Feb 2023 04:54:43 +0000
Message-ID: <217962.c1442809708@nixpkgs.nixlore.dev>
In-Reply-To: <217962@nixpkgs.nixlore.dev>
References: <217962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217962#issuecomment-1442809708
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one issue i can think of is that users may use the env  list values outside of overrideAttrs so they will be strings, but in that case there will be a error so it shouldn't be a big issue
