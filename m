From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-18
Date: Mon, 24 Apr 2023 06:48:06 +0000
Message-ID: <226795.c1519481223@nixpkgs.nixlore.dev>
In-Reply-To: <226795@nixpkgs.nixlore.dev>
References: <226795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226795#issuecomment-1519481223
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no idea why https://github.com/NixOS/nixpkgs/pull/226795/commits/e7eb209fed6d400bab258baece1c6f6f50e14eea was x86_64-darwin-only: setting `stripDebugFlags = [ "-S" ];` fixes the build of `postgresql` on aarch64-darwin. Also, the only uses of `stripDebugFlags` in nixpkgs belong to `ghc`.
