From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: make global redirect vhost option accept exceptions
Date: Thu, 01 Dec 2022 13:39:32 +0000
Message-ID: <201867.r1201005826@nixpkgs.nixlore.dev>
In-Reply-To: <201867@nixpkgs.nixlore.dev>
References: <201867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201867#pullrequestreview-1201005826
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, could you add a NixOS test for this?
I think we have no test for globalRedirect in `nixos/tests/nginx.nix`, but it would be a good time to add it. I can walk you through the process if you need help. :)

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
