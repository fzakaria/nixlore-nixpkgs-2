From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.{herelib,pipebang}: remove
Date: Sat, 22 Oct 2022 12:43:35 +0000
Message-ID: <196578.r1151953299@nixpkgs.nixlore.dev>
In-Reply-To: <196578@nixpkgs.nixlore.dev>
References: <196578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196578#pullrequestreview-1151953299
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I grep-ed and don't see them being used. nixpkgs already has ppx_here and ppx_pipebang. They are on janestreet-deprecated so it seems fine to me. No new code is added so it should still build on Darwin since you build on linux

Reviewed-by: Et7f3 <Et7f3@users.noreply.github.com>
