From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.8.3 -> 0.9.0
Date: Fri, 07 Apr 2023 14:15:29 +0000
Message-ID: <225152.c1500329687@nixpkgs.nixlore.dev>
In-Reply-To: <225152@nixpkgs.nixlore.dev>
References: <225152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225152#issuecomment-1500329687
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage I think that it won't build without `CoreServices`. The change you made is necessary AFAICT. I ran `nix build "github:teto/nixpkgs?rev=18adb220145f31f7b1bb507b13b7badb76f4c98b"#neovim` which is just the derivation without `CoreServices`, and that fails to link. But this branch as it currently stands builds correctly.
