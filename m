From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: succeed mount-pstore.service without backend
Date: Mon, 26 Jul 2021 16:24:49 +0000
Message-ID: <131587.c886847773@nixpkgs.nixlore.dev>
In-Reply-To: <131587@nixpkgs.nixlore.dev>
References: <131587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131587#issuecomment-886847773
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS systemd isn't responsible for mounting any of the special filesystems. I am not sure why that is. Probably just for legacy reasons.
