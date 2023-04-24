From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildLuaPackage: enable __structuredAttrs rocks
Date: Mon, 24 Apr 2023 14:20:11 +0000
Message-ID: <224553.c1520255944@nixpkgs.nixlore.dev>
In-Reply-To: <224553@nixpkgs.nixlore.dev>
References: <224553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224553#issuecomment-1520255944
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you have specific examples in mind ? maybe you hit this because you are running out of tree lua modules ? I ran nixpkgs-review on it and was able to build everything. There should be no need to pass a passthru anymore. The meta might be broken indeed.
