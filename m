From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Fri, 01 Sep 2023 22:38:30 +0000
Message-ID: <251687.r1607728515@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#pullrequestreview-1607728515
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NGINX configuration is an impeding maintenance disaster IMHO. We ought to separate CryptPad specific needs (and abstract over them in the right way, including changes **inside** the NGINX module, I am a maintainer of it and can help towards that) and stuff that a user can enable: HSTS, OSCP stapling, TLS hardening, etc.
