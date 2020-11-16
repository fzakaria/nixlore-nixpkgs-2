From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.owl: 0.10.0 -> 1.0.0
Date: Mon, 16 Nov 2020 09:00:58 +0000
Message-ID: <103948.c727838304@nixpkgs.nixlore.dev>
In-Reply-To: <103948@nixpkgs.nixlore.dev>
References: <103948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103948#issuecomment-727838304
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update. Would you like to also clean a bit the dependency list of `owl`? It seem that `stdlib-shims` is no longer needed and that `stdio` needs not be propagated.
