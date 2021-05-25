From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeal: Use the main qt5 libraries set
Date: Tue, 25 May 2021 07:00:41 +0000
Message-ID: <124287.c847601470@nixpkgs.nixlore.dev>
In-Reply-To: <124287@nixpkgs.nixlore.dev>
References: <124287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124287#issuecomment-847601470
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM but fails for aarch64 though

It seems to be an instance of the `sandbox-path` issue in the Nix config (the one fixed in https://github.com/NixOS/nixpkgs/pull/124237). I have it locally built for aarch64 and it builds fine
