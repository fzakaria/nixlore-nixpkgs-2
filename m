From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: fix admin user password seed and SMTP passwords
Date: Mon, 03 Jul 2023 00:48:50 +0000
Message-ID: <241126.c1617061793@nixpkgs.nixlore.dev>
In-Reply-To: <241126@nixpkgs.nixlore.dev>
References: <241126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241126#issuecomment-1617061793
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small thing to be aware, is that the secrets are viewable by anyone doing a systemctl status. Its not ideal, but from what i know, there is no better way to handle it when upstream doesnt read secrets from a file.
