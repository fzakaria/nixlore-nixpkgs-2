From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add nixpkgs tooling for `pnpm-lock.yaml`
Date: Tue, 31 Oct 2023 14:07:01 +0000
Message-ID: <231513.c1787291394@nixpkgs.nixlore.dev>
In-Reply-To: <231513@nixpkgs.nixlore.dev>
References: <231513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231513#issuecomment-1787291394
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like that, but nix optimize should replace the files with hard links and this copy would only occur during the build stage.
