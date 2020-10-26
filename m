From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: remove services.caddy.agree
Date: Mon, 26 Oct 2020 15:50:21 +0000
Message-ID: <101067.c716639084@nixpkgs.nixlore.dev>
In-Reply-To: <101067@nixpkgs.nixlore.dev>
References: <101067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101067#issuecomment-716639084
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn’t the caddy 2 module still require this (or check security.acme.acceptTerms, which would probably make more sense that a sperrte option meaning the same thing)? It looks like it will still request certificates from letsencrypt automatically by default? cc @sephii
