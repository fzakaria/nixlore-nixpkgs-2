From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't discard string context from ContentAddressed derivations
Date: Mon, 25 Nov 2024 18:34:05 +0000
Message-ID: <214044.c2498760351@nixpkgs.nixlore.dev>
In-Reply-To: <214044@nixpkgs.nixlore.dev>
References: <214044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214044#issuecomment-2498760351
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador Yes that's right. We should do this instead of those manual fixes. I am thinking about a longer-term solution.

**edit** https://github.com/NixOS/nix/issues/11954 and https://github.com/NixOS/nix/issues/11955 is my thoughts.
