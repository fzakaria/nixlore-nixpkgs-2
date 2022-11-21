From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.carton,ocamlPackages.carton-git,ocamlPackages.carton-lwt: 0.4.4 -> 0.6.0
Date: Mon, 21 Nov 2022 07:19:33 +0000
Message-ID: <202099.c1321560198@nixpkgs.nixlore.dev>
In-Reply-To: <202099@nixpkgs.nixlore.dev>
References: <202099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202099#issuecomment-1321560198
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please double-check the inputs to `carton-git`: for instance, `bigarray-compat` is no longer needed.
