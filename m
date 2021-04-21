From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages: init a bunch of libraries for the MirageOS xen target
Date: Wed, 21 Apr 2021 20:31:56 +0000
Message-ID: <118066.c824338439@nixpkgs.nixlore.dev>
In-Reply-To: <118066@nixpkgs.nixlore.dev>
References: <118066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118066#issuecomment-824338439
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t understand why the `PKG_CONFIG_PATH` environment variable is set within the `findlib` hook: the two things look unrelated.
