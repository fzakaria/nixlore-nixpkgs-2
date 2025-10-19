From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hledger-utils: init at 1.12.1 (also init so far unpackaged dependencies)
Date: Sun, 19 Oct 2025 03:31:43 +0000
Message-ID: <212407.c3419180829@nixpkgs.nixlore.dev>
In-Reply-To: <212407@nixpkgs.nixlore.dev>
References: <212407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212407#issuecomment-3419180829
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why was hledger-utils added to python3Packages? It doesn't provide a public Python API. Please move it to `pkgs/by-name`.
