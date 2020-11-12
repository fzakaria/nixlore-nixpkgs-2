From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-static: Add static dependencies to LDFLAGS
Date: Thu, 12 Nov 2020 15:22:38 +0000
Message-ID: <103443.c726145627@nixpkgs.nixlore.dev>
In-Reply-To: <103443@nixpkgs.nixlore.dev>
References: <103443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103443#issuecomment-726145627
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patched the configure script to use pkg-config with --static (which is cleaner than manually giving the required libs)
