From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Tue, 19 Dec 2023 19:27:34 +0000
Message-ID: <255023.c1863354450@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1863354450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think this makes sense and I use it as an indented configuration in my oauth2-proxy config.

Edit: We could fix this by putting the auth_request in the http block
https://nginx.org/en/docs/http/ngx_http_auth_request_module.html#auth_request
https://search.nixos.org/options?channel=unstable&show=services.nginx.commonHttpConfig&query=commonHttp
