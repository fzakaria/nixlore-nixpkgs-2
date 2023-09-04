From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats: Add libconfig format generator
Date: Mon, 04 Sep 2023 13:41:37 +0000
Message-ID: <246115.c1705298416@nixpkgs.nixlore.dev>
In-Reply-To: <246115@nixpkgs.nixlore.dev>
References: <246115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246115#issuecomment-1705298416
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to move (at least) `formats.libconfig.type` outside `pkgs`?
Otherwise modules depending on this type must use `meta.buildDocsInSandbox = false`.
