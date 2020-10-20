From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/acme: order after nss-lookup.target
Date: Tue, 20 Oct 2020 21:43:23 +0000
Message-ID: <99901.c713157127@nixpkgs.nixlore.dev>
In-Reply-To: <99901@nixpkgs.nixlore.dev>
References: <99901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99901#issuecomment-713157127
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a socket-activated dns server like resolved should help here. As systemd will buffer the requests whilst the server is down or restarting.
