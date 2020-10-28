From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cryptography: Fix CVE-2020-25659
Date: Wed, 28 Oct 2020 18:50:40 +0000
Message-ID: <101929.c718138249@nixpkgs.nixlore.dev>
In-Reply-To: <101929@nixpkgs.nixlore.dev>
References: <101929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101929#issuecomment-718138249
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixops needs to be updated to python3, we probably have a very old version on nixpkgs
cachix uses it to generate some docs, that should be able to be converted over to python3 as well
