From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimfw: fix generated init.zsh to use $out
Date: Thu, 23 Feb 2023 19:39:03 +0000
Message-ID: <217876.c1442326264@nixpkgs.nixlore.dev>
In-Reply-To: <217876@nixpkgs.nixlore.dev>
References: <217876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217876#issuecomment-1442326264
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier I looked into that, but `ZIM_HOME` also functions as a place for the framework to download modules at runtime, so it can't be in the read only nix store.
