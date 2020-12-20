From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next with systemd privacy fix
Date: Sun, 20 Dec 2020 11:21:51 +0000
Message-ID: <107086.c748594413@nixpkgs.nixlore.dev>
In-Reply-To: <107086@nixpkgs.nixlore.dev>
References: <107086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107086#issuecomment-748594413
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finished bisecting, it's indeed caused by ccfd26ef14ea213320f0b49db3fb347785b38f06. cc @Mic92 

It also affects all wineWowPackages, not just .staging.
