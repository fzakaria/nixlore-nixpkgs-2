From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: add missing tools
Date: Sun, 31 May 2020 21:41:56 +0000
Message-ID: <89195.c636534319@nixpkgs.nixlore.dev>
In-Reply-To: <89195@nixpkgs.nixlore.dev>
References: <89195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89195#issuecomment-636534319
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased commit against master. I also had to add `apksigner` as a dependency to make the apk tests work with `146` and `enableBloat`.

However, now that I've rebased against master, an indirect dependency is failing to build for me: `multipath-tools`.
