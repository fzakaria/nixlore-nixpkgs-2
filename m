From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-utils: fix wrapper shebang when cross-compiling
Date: Tue, 06 Oct 2020 02:26:07 +0000
Message-ID: <99532.c703990417@nixpkgs.nixlore.dev>
In-Reply-To: <99532@nixpkgs.nixlore.dev>
References: <99532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99532#issuecomment-703990417
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh my bad, but it definitely *should* be `shell = pkgs.targetPackages.runtimeShell`.
