From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apple_sdks: init with 11.1, 11.3, 12.1, 12.3, 13.1, and 13.3
Date: Sun, 14 May 2023 07:06:21 +0000
Message-ID: <229210.c1546826006@nixpkgs.nixlore.dev>
In-Reply-To: <229210@nixpkgs.nixlore.dev>
References: <229210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229210#issuecomment-1546826006
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a first pass at generating information for OSS distributions using https://github.com/NixOS/nixpkgs/blob/7713b3235abf54d8b5cdc25576df3917134cc76f/pkgs/os-specific/darwin/apple-source-releases/generate-distribution-releases.py.

Haven't tried building any of the actual distributions with that, but should be doable using the releases/generic builder pattern.
