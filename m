From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 15:40:42 +0000
Message-ID: <147973.c982756887@nixpkgs.nixlore.dev>
In-Reply-To: <147973@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#issuecomment-982756887
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just tested this on a server.
I was a little worried about extraConfig from caddy being appended to the caddy config, because that is where I put all the common snippets to my other configurations. It did work without a problem though.
I'm personally fine with this PR.
