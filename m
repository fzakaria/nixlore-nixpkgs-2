From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdk-pixbuf: move GDK_PIXBUF_MODULE_FILE to sessionVariables
Date: Sun, 26 Mar 2023 12:51:21 +0000
Message-ID: <185528.c1484087308@nixpkgs.nixlore.dev>
In-Reply-To: <185528@nixpkgs.nixlore.dev>
References: <185528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185528#issuecomment-1484087308
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not see any issues with this change. There were issues with conflicts when some other variables were moved but that should not be a problem here, as `GDK_PIXBUF_MODULE_FILE` can only contain a single value.
