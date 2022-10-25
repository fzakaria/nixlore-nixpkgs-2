From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Tue, 25 Oct 2022 09:47:05 +0000
Message-ID: <181478.c1290281211@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#issuecomment-1290281211
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will probably not work correctly, more info:
https://trac.nginx.org/nginx/ticket/676
https://mailman.nginx.org/pipermail/nginx/2014-November/045738.html
http://nginx.org/en/docs/http/server_names.html#virtual_server_selection
