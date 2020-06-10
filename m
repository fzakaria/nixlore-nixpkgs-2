From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shards: 0.10.0 -> 0.11.0
Date: Wed, 10 Jun 2020 10:36:44 +0000
Message-ID: <89863.c641915371@nixpkgs.nixlore.dev>
In-Reply-To: <89863@nixpkgs.nixlore.dev>
References: <89863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89863#issuecomment-641915371
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I probably misread what `Shards v0.11.1 is bundled in this release.` means, it definitely is not bundled with Crystal itself yet. So yeah, we will need both versions.
Maybe we should try to work one something like `crystal.withPackages` that automatically selects the correct `shards` version?
