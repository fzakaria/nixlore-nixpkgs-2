From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 18:09:13 +0000
Message-ID: <127863.c867849409@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#issuecomment-867849409
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, I don't think it makes sense to have a `qmk_firmware` package.

I think a `build.nix` script within the `qmk_firmware` project _could_ be interesting though 🤔 and that we should add this bumped `qmk_cli` as a `buildInput` for the existing `shell.nix` file.
