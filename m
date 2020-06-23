From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokei: 11.2.1 -> 12.0.3
Date: Tue, 23 Jun 2020 02:15:57 +0000
Message-ID: <91298.r435393106@nixpkgs.nixlore.dev>
In-Reply-To: <91298@nixpkgs.nixlore.dev>
References: <91298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91298#pullrequestreview-435393106
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on macOS

https://github.com/NixOS/nixpkgs/pull/91298
1 package built:
tokei

Bizarrely, `tokei -o yaml` tells me it was compiled without `yaml` even though this derivation specifies `cargoBuildFlags = [ "--features" "all" ]`. tokei 11.2.1 correctly includes the other output formats.
