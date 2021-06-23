From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: init at 2021-06-22-409efe02 (jpeg-xl reference implementation)
Date: Wed, 23 Jun 2021 09:14:16 +0000
Message-ID: <103160.c866671579@nixpkgs.nixlore.dev>
In-Reply-To: <103160@nixpkgs.nixlore.dev>
References: <103160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866671579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the internal compiler error failure on `aarch64-linux` failure in [#103160 (comment)](https://github.com/NixOS/nixpkgs/pull/103160#issuecomment-866388610), should I disable that arch, or leave it on so we can see if a future compiler upgrade will auto-fix it?

Marking it broken saves hydra resources.
