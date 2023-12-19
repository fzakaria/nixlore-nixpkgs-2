From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Tue, 19 Dec 2023 16:25:39 +0000
Message-ID: <255023.c1863086189@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1863086189
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this module protect only the `/` location of the vhost? I had a similar problem with the oauth2-proxy vhost option a while back too.
