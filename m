From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] relibc: fix for nix 3.0
Date: Mon, 19 Oct 2020 18:25:58 +0000
Message-ID: <101057.c712360279@nixpkgs.nixlore.dev>
In-Reply-To: <101057@nixpkgs.nixlore.dev>
References: <101057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101057#issuecomment-712360279
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the actual fix is you should use `fetchzip` instead of the builtin fetchTarball, as we *don't* want hydra to have to download this at eval time.
