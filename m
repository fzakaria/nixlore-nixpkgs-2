From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.zed: 3.1.0 -> 3.2.0, ocamlPackages.lambdaterm: 3.2.0 -> 3.3.1
Date: Thu, 20 Oct 2022 15:12:19 +0000
Message-ID: <196362.c1285714063@nixpkgs.nixlore.dev>
In-Reply-To: <196362@nixpkgs.nixlore.dev>
References: <196362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196362#issuecomment-1285714063
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It can't build on OCaml < 4.08 because of cohttp 5.0 dependency. Marked it as broken for now.
