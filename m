From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: We have two separate Hy derivations
Date: Tue, 03 May 2022 20:25:51 +0000
Message-ID: <171428.c1116562365@nixpkgs.nixlore.dev>
In-Reply-To: <171428@nixpkgs.nixlore.dev>
References: <171428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171428#issuecomment-1116562365
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Created a PR removing `hy` and keeping `python3Packages.hy`, while also making `python3Packages.hy` has the same `hyDefinedPythonPackages` parameter for backwards compatibility: https://github.com/NixOS/nixpkgs/pull/171432
