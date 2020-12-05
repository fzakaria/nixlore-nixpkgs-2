From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchMavenArtifact: support artifact classifier syntax
Date: Sat, 05 Dec 2020 17:58:12 +0000
Message-ID: <103755.c739327893@nixpkgs.nixlore.dev>
In-Reply-To: <103755@nixpkgs.nixlore.dev>
References: <103755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103755#issuecomment-739327893
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@terlar your patch works, I tested it with unpushed changes on clj2nix. While this will cause illegal argument, I'll most likely modify clj2nix to use fetchMavenArtifact from this pr when I push my changes there.
