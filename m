From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pounce: init module
Date: Sat, 12 Mar 2022 16:37:16 +0000
Message-ID: <163862.r908023519@nixpkgs.nixlore.dev>
In-Reply-To: <163862@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862#pullrequestreview-908023519
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the descriptions of this module definitely need some touching up. service definition looks mostly fine, but can probably have more hardening options (cf `systemd-analyze security pounce.service`) applied to it if you're up to it. `NoNewPrivileges` should definitely be set though.
