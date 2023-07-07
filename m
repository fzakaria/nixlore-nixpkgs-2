From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/n8n: correct configuration, webhookUrl type
Date: Fri, 07 Jul 2023 13:53:42 +0000
Message-ID: <241783.c1625452036@nixpkgs.nixlore.dev>
In-Reply-To: <241783@nixpkgs.nixlore.dev>
References: <241783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241783#issuecomment-1625452036
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can check if the string of `cfg.webhookUrl` is in the systemd file which gets placed in `/etc/systemd/system/`
