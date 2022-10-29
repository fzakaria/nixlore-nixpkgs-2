From: "jqqqqqqqqqq" <jqqqqqqqqqq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Sat, 29 Oct 2022 21:24:27 +0000
Message-ID: <198529.c1295982633@nixpkgs.nixlore.dev>
In-Reply-To: <198529@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#issuecomment-1295982633
X-GitHub-Login: jqqqqqqqqqq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse 
The problem is my 443 is occupied by other program (a new load balancer) and I have too many pieces of vhost configs that used to listen on 443 by default. I want to move all of them to 8443. Not sure if there is other workaround but changing default listen port sound like the only easy way.
