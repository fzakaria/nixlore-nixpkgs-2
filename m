From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: fix admin user password seed and SMTP passwords
Date: Mon, 03 Jul 2023 10:52:40 +0000
Message-ID: <241126.c1617917871@nixpkgs.nixlore.dev>
In-Reply-To: <241126@nixpkgs.nixlore.dev>
References: <241126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241126#issuecomment-1617917871
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One small thing to be aware, is that the secrets are viewable by anyone doing a systemctl status. Its not ideal, but from what i know, there is no better way to handle it when upstream doesnt read secrets from a file.

Is it? I think the `export` won't make the environment variables available at all.
