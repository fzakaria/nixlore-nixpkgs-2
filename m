From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: prevent build result from being garbage-collected in switch
Date: Wed, 26 Oct 2022 07:44:10 +0000
Message-ID: <118946.r1156012167@nixpkgs.nixlore.dev>
In-Reply-To: <118946@nixpkgs.nixlore.dev>
References: <118946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118946#pullrequestreview-1156012167
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you test the flake case? It would seem weird to me that it still works without defining `pathToConfig` in that case? How does this interact with remote building?
