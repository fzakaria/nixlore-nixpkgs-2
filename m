From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Mon, 25 Jul 2022 19:42:25 +0000
Message-ID: <181478.r1049972382@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#pullrequestreview-1049972382
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am by no means an nginx expert, but I have some experience with it, and these look sound to me.  We still have the recommended TLS defaults set globally, and the user is now able to override these on a per-vhost level without having to resort to writing raw nginx config in the `services.nginx.virtualHosts.<name>.extraConfig` option.

Reviewed-by: aidalgol <aidalgol@users.noreply.github.com>
