From: "stevenroose" <stevenroose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add PeerTube package (v3.1.0), without module
Date: Tue, 13 Apr 2021 13:11:33 +0000
Message-ID: <119319.c818723925@nixpkgs.nixlore.dev>
In-Reply-To: <119319@nixpkgs.nixlore.dev>
References: <119319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119319#issuecomment-818723925
X-GitHub-Login: stevenroose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed some changes:
- add nodejs export so that module can use the same version
- inherit nodejs from default.nix into server.nix and client.nix
- @SuperSandro2000 's comments (I don't understand the difference between buildInputs and nativeBuildInputs)
- fixed commit message as per @Synthetica9 's suggestion
