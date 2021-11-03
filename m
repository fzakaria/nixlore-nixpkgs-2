From: "arbourd" <arbourd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-sql-proxy: 1.26.0 -> 1.27.0
Date: Wed, 03 Nov 2021 18:57:16 +0000
Message-ID: <144511.c959830006@nixpkgs.nixlore.dev>
In-Reply-To: <144511@nixpkgs.nixlore.dev>
References: <144511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144511#issuecomment-959830006
X-GitHub-Login: arbourd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, probably. They are mounting actual filesystems too so I'm not sure how well that'll work in nix CI (new here).

I opened a PR that actively skips the fuse related tests here: https://github.com/GoogleCloudPlatform/cloudsql-proxy/pull/1004 That might also be a bad idea.
