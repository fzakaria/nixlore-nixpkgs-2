From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cgit: init
Date: Fri, 22 Apr 2022 21:43:58 +0000
Message-ID: <167319.c1106904152@nixpkgs.nixlore.dev>
In-Reply-To: <167319@nixpkgs.nixlore.dev>
References: <167319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167319#issuecomment-1106904152
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH we have a lot of other services that are not part of `services.{nginx,httpd}`, but configure vhosts for these reverse proxies. IMHO the `services.nginx` namespace should only be used for options that are **specific** to the nginx service and not for other services that happen to use nginx.
