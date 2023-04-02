From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix: 22.11 -> 23.03
Date: Sun, 02 Apr 2023 23:10:53 +0000
Message-ID: <224397.c1493463147@nixpkgs.nixlore.dev>
In-Reply-To: <224397@nixpkgs.nixlore.dev>
References: <224397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224397#issuecomment-1493463147
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except `buildins.readFile` does not seem to want to read from `${src}/Cargo.lock`. That's probably [IFD](https://nixos.wiki/wiki/Import_From_Derivation), because `src` is a Fixed-Output Derivation (FOD).
