From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] conan: 2.0.0 -> 2.0.5
Date: Mon, 22 May 2023 15:17:28 +0000
Message-ID: <233184.c1557410239@nixpkgs.nixlore.dev>
In-Reply-To: <233184@nixpkgs.nixlore.dev>
References: <233184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233184#issuecomment-1557410239
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I've disabled the sandbox as on ofborg and Hydra. Probably needs `__darwinAllowLocalNetworking = true;` for a sandboxed build.
