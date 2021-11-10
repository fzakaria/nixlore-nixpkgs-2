From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix run nixpkgs#fortune does not run
Date: Wed, 10 Nov 2021 07:03:32 +0000
Message-ID: <145314.c964841110@nixpkgs.nixlore.dev>
In-Reply-To: <145314@nixpkgs.nixlore.dev>
References: <145314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145314#issuecomment-964841110
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix is to add `mainProgram = "fortune";` in https://github.com/NixOS/nixpkgs/blob/c935f5e0add2cf0ae650d072c8357533e21b0c35/pkgs/tools/misc/fortune/default.nix#L42
