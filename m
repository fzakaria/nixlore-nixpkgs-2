From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireguard: add reload support
Date: Sat, 18 Dec 2021 18:08:33 +0000
Message-ID: <151192.c997240486@nixpkgs.nixlore.dev>
In-Reply-To: <151192@nixpkgs.nixlore.dev>
References: <151192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151192#issuecomment-997240486
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't mean anything related to `wireguard` at all. I meant that `reloadIfChanged` prevents software from restarting which can be problematic when you do a NixOS upgrade that includes security patches for `wireguard` (or any of its dependencies) and then forget to manually restart the service.
