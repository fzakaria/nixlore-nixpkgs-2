From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/envoy: init
Date: Mon, 04 Apr 2022 18:09:26 +0000
Message-ID: <166894.r930770257@nixpkgs.nixlore.dev>
In-Reply-To: <166894@nixpkgs.nixlore.dev>
References: <166894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166894#pullrequestreview-930770257
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking good :)

can we apply some more hardening to the service? (see eg `systemd-analyze security envoy.service` for possible hardenings)
