From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: pname="tor-browser" to make `nix run` work
Date: Tue, 08 Jun 2021 14:47:31 +0000
Message-ID: <126164.c856833243@nixpkgs.nixlore.dev>
In-Reply-To: <126164@nixpkgs.nixlore.dev>
References: <126164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126164#issuecomment-856833243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can achieve the desired effect better by setting `meta.mainProgram` to `"tor-browser"`. See #125378 for an example.
> 
> I suggest to close this PR and do it via that attribute, or rename it and do it here.

Please do that instead because pname should match the attr name.
