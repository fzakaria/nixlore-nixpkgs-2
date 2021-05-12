From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 0verkill: fix darwin build
Date: Wed, 12 May 2021 17:10:13 +0000
Message-ID: <122657.c839948604@nixpkgs.nixlore.dev>
In-Reply-To: <122657@nixpkgs.nixlore.dev>
References: <122657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122657#issuecomment-839948604
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres, I wouldn't really call this a custom patch, but rather, it's just changing the build environment on macOS to ensure the required compiler is present. I'm not sure, but looking at the Hydra build logs, it seems like this package may have never successfully built on `x86_64-darwin` systems even though `meta.platform` claims it should. ¯\_(ツ)_/¯
