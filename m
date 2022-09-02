From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Fri, 02 Sep 2022 22:22:17 +0000
Message-ID: <176025.c1235937575@nixpkgs.nixlore.dev>
In-Reply-To: <176025@nixpkgs.nixlore.dev>
References: <176025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176025#issuecomment-1235937575
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, you can use a Unix domain socket. I use `uri = "postgres:///mautrix_whatsapp?host=/run/postgresql";`.
