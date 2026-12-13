From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calls
Date: Sun, 13 Dec 2026 19:03:33 +0000
Message-ID: <601968.c7678386905@nixpkgs.nixlore.dev>
In-Reply-To: <601968@nixpkgs.nixlore.dev>
References: <601968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/601968#issuecomment-7678386905
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213190333.udZYKraw7MvfzhOj4v45yFXqE8dELhBOyz62qgZONR8@z>

calls builds on Hydra, the tests are just a little flaky sometimes.

https://hydra.nixos.org/job/nixpkgs/unstable/calls.x86_64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/calls.aarch64-linux

However, the build log you posted doesn't match the Hydra logs of the failure. Any chance you're building on a system that generally doesn't support bwrap / user namespaces, such as GitHub Actions?
