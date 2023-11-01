From: "gmemstr" <gmemstr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix build and update to v2.0.2
Date: Wed, 01 Nov 2023 09:45:54 +0000
Message-ID: <253235.c1788679976@nixpkgs.nixlore.dev>
In-Reply-To: <253235@nixpkgs.nixlore.dev>
References: <253235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253235#issuecomment-1788679976
X-GitHub-Login: gmemstr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not very deterministic, but I wonder if we add this package to `nixpkgs`, maybe under `coder-server` (or maybe replace the existing package, and move the existing definition to `coder-client`? Don't know what that would break though). @ghuntley @urandom2 thoughts? It seems like in its current state Coder is going to be tricky for us to build from source.
