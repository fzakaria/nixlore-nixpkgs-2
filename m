From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openai: 0.19.0 -> 0.20.0
Date: Thu, 16 Jun 2022 00:26:07 +0000
Message-ID: <177817.c1157098692@nixpkgs.nixlore.dev>
In-Reply-To: <177817@nixpkgs.nixlore.dev>
References: <177817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177817#issuecomment-1157098692
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I was not able to build locally on Darwin since some dependencies are broken, namely `pytorch` (which I've submitted a separate PR to fix) and `pyopenssl` (which once the other PR lands, will still prevent this package from building on `aarch64-darwin`).

However, it still seemed worth submitting this PR since @ofborg will be able to confirm whether it builds in Linux, and I'd like to keep the package up to date.
