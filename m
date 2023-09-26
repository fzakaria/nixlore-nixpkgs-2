From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.remod-cli: init at 1.0.1
Date: Tue, 26 Sep 2023 21:18:53 +0000
Message-ID: <119589.c1736315932@nixpkgs.nixlore.dev>
In-Reply-To: <119589@nixpkgs.nixlore.dev>
References: <119589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119589#issuecomment-1736315932
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remod uses yarn, so afaiu it is not a candidate for `buildNpmPackage` based on my reading of https://github.com/NixOS/nixpkgs/issues/229475
