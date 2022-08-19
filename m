From: "OlivierNicole" <OlivierNicole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopsuinfo: init at 0.1.1
Date: Fri, 19 Aug 2022 09:50:25 +0000
Message-ID: <185898.c1220479855@nixpkgs.nixlore.dev>
In-Reply-To: <185898@nixpkgs.nixlore.dev>
References: <185898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185898#issuecomment-1220479855
X-GitHub-Login: OlivierNicole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If upstream does not support darwin then set `meta.platforms = lib.platforms.linux;`.

Did that. See https://github.com/nwg-piotr/gopsuinfo/issues/5: we should mark this package as Linux-only until someone wants to contribute to fix the darwin build.
