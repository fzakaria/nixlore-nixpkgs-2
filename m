From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: pipe ninja output through cat in hooks
Date: Tue, 29 Mar 2022 20:38:21 +0000
Message-ID: <149810.c1082351379@nixpkgs.nixlore.dev>
In-Reply-To: <149810@nixpkgs.nixlore.dev>
References: <149810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149810#issuecomment-1082351379
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>yes please. ignoring exit codes in a builder should never happen :flushed:</del?

edit: after experimenting locally, probably not. stdenv does set `-o pipefail` so this won't affect builds within nix itself, only in nix-shell. and that's not even limited to ninja.
