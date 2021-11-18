From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Thu, 18 Nov 2021 15:42:30 +0000
Message-ID: <141650.c972985086@nixpkgs.nixlore.dev>
In-Reply-To: <141650@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#issuecomment-972985086
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering why the stderr error message doesn't show up on `systemctl status` (`Error: Os { code: 98, kind: AddrInUse, message: "Address already in use" }`), do I need to change the `StandardError` service option?
