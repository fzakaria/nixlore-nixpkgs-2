From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression on xfce due to alias cleanup
Date: Fri, 27 May 2022 08:00:01 +0000
Message-ID: <174880.c1139376176@nixpkgs.nixlore.dev>
In-Reply-To: <174880@nixpkgs.nixlore.dev>
References: <174880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174880#issuecomment-1139376176
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it is due to the removal of 
`inherit (pkgs) dconf vte;`
because on another machine I  have the same issue with `vte`
