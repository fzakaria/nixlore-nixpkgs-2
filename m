From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: clear clients Connection headers
Date: Mon, 30 Jan 2023 19:14:46 +0000
Message-ID: <196154.c1409194815@nixpkgs.nixlore.dev>
In-Reply-To: <196154@nixpkgs.nixlore.dev>
References: <196154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196154#issuecomment-1409194815
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clients shouldn't close the keep alive connections to upstreams because they need to be reopened all the time which is unnecessary.

> for example https://www.nginx.com/blog/avoiding-top-10-nginx-configuration-mistakes/#no-keepalives
