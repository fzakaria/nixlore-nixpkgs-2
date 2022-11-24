From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix pkgsMusl.cargo via cargoSetupHook
Date: Thu, 24 Nov 2022 23:47:57 +0000
Message-ID: <198311.c1326896022@nixpkgs.nixlore.dev>
In-Reply-To: <198311@nixpkgs.nixlore.dev>
References: <198311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198311#issuecomment-1326896022
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's actually specifically the unstable.* options that cause this. Nevertheless, this causes some breakage of project cargo config files.
