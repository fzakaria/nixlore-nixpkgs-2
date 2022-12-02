From: "jooooscha" <jooooscha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gollum: add options for user and group of gollum process
Date: Fri, 02 Dec 2022 12:10:26 +0000
Message-ID: <203621.c1335146827@nixpkgs.nixlore.dev>
In-Reply-To: <203621@nixpkgs.nixlore.dev>
References: <203621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203621#issuecomment-1335146827
X-GitHub-Login: jooooscha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option for the user is named gollum, but as far as I know, the `name` options overrides this. Therefore, If I set this to my actual linux user account, no extra account would be added. But I could also just rename the `gollum` account, If, for example, I wanted the extra account but with a different name.

Maybe we should make this clearer by not using `gollum`, but I don't see a logical error here.
