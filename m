From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Tue, 19 Dec 2023 17:24:20 +0000
Message-ID: <255023.c1863195146@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1863195146
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty positive that it does not. Just checked that I get an 401 Authorization Required as expected if I let my vhost listen to 0.0.0.0 and curl from outside my tailnet, even for subpaths like /foo/bar.

Also, the config is pretty much taken from upstreams example in https://github.com/tailscale/tailscale/tree/main/cmd/nginx-auth#configuration.

If you believe this is an error, could you please elaborate how your problem was similar and provide an example?
