From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: pname="tor-browser" to make `nix run` work
Date: Tue, 08 Jun 2021 08:35:35 +0000
Message-ID: <126164.c856575270@nixpkgs.nixlore.dev>
In-Reply-To: <126164@nixpkgs.nixlore.dev>
References: <126164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126164#issuecomment-856575270
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can achieve the desired effect better by setting `meta.mainProgram` to `"tor-browser"`. See https://github.com/NixOS/nixpkgs/pull/125378 for an example.

I suggest to close this PR and do it via that attribute, or rename it and do it here.
