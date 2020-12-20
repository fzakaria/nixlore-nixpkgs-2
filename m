From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix 2.4: include lowdown in both buildInputs and nativeBuildInputs.
Date: Sun, 20 Dec 2020 18:12:45 +0000
Message-ID: <107163.c748641532@nixpkgs.nixlore.dev>
In-Reply-To: <107163@nixpkgs.nixlore.dev>
References: <107163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107163#issuecomment-748641532
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure that would help. As I understand it, `strictDeps` makes sure nothing in `nativeBuildInputs` ends up in the closure; nix statically links to lowdown, so it wouldn't get caught by `strictDeps`.
