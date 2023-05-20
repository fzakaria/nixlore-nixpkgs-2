From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Sat, 20 May 2023 13:01:02 +0000
Message-ID: <222354.c1555906925@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1555906925
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(also filed caddyserver/caddy#5548 proposing that caddy no longer generate a default ETag or send a Last-Modified header when mtime==0 or mtime==1; too early to say what the reception will be, but if we _did_ provide an optional handler/plugin, that would make the consequences of not using it less severe).
