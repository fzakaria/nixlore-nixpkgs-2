From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Thu, 01 Dec 2022 23:05:54 +0000
Message-ID: <200682.c1334560294@nixpkgs.nixlore.dev>
In-Reply-To: <200682@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#issuecomment-1334560294
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably take care of setting up the 301 redirection ourselves if `configureNginx` is enabled and `localDomain != webDomain`. This assumes the web domain and local domain are on the same machine, which is probably a common enough setup? We could also make it conditional on an additional `configureNginxRedirections` option.

👍 ship it into the branch but only if `configureNginx` is enabled.
