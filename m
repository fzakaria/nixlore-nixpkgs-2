From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: allow system resolvconf implementation if available
Date: Tue, 28 Sep 2021 20:38:26 +0000
Message-ID: <139530.c929607215@nixpkgs.nixlore.dev>
In-Reply-To: <139530@nixpkgs.nixlore.dev>
References: <139530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139530#issuecomment-929607215
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could be done via modules but then the issue wouldn't be solved if you use nixpkgs on eg Debian.

This is not correct. Other distros control which resolvconf is installed based on what resolver is used.

Please do not submit this patch.
