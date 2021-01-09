From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: 0.22.0 -> 0.23.0
Date: Sat, 09 Jan 2021 11:16:52 +0000
Message-ID: <108845.c757134429@nixpkgs.nixlore.dev>
In-Reply-To: <108845@nixpkgs.nixlore.dev>
References: <108845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108845#issuecomment-757134429
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change also rebuilds `zha-quirks`, which was a surprise, as it depends on `conftest`. It'd be nice to see some `conftest` used to test other software in the wild but after looking into it I don't think it actually needs `conftest`.

See PR #108846
