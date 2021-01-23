From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Agda don't install Everything module
Date: Sat, 23 Jan 2021 22:26:31 +0000
Message-ID: <110512.c766189412@nixpkgs.nixlore.dev>
In-Reply-To: <110512@nixpkgs.nixlore.dev>
References: <110512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110512#issuecomment-766189412
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some refactorings to test the `interfaceFile` function. I basically moved the function definition to `lib.nix`, which is imported as `agdaLib` and exposed as `agda.lib`.
