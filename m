From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.topology: init
Date: Tue, 01 Jun 2021 10:40:16 +0000
Message-ID: <122365.c852020929@nixpkgs.nixlore.dev>
In-Reply-To: <122365@nixpkgs.nixlore.dev>
References: <122365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122365#issuecomment-852020929
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. The propagate-build-inputs in topology uses `defaultVersion` which may be wrong when overriding. This is not a big deal and is a general limitation of mkCoqDerivation (we need to know the actual version!). Improving this is left as future work.
