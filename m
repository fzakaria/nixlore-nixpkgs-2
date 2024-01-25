From: "mbwk" <mbwk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.protoc-gen-ts: init at 2.9.1
Date: Thu, 25 Jan 2024 22:10:04 +0000
Message-ID: <256170.c1911080643@nixpkgs.nixlore.dev>
In-Reply-To: <256170@nixpkgs.nixlore.dev>
References: <256170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256170#issuecomment-1911080643
X-GitHub-Login: mbwk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried regenerating the lockfile for protobuf-ts in a separate branch and buildNpmPackage works after doing so (it fails again later when trying to run the tests, but that can easily be fixed or skipped)
