From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vite: init at 4.0.3
Date: Thu, 20 Jul 2023 15:13:08 +0000
Message-ID: <207708.c1644110298@nixpkgs.nixlore.dev>
In-Reply-To: <207708@nixpkgs.nixlore.dev>
References: <207708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207708#issuecomment-1644110298
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Adding new packages to `nodePackages` is highly discouraged because of its size and unmaintainable status. Please use `buildNpmPackage` instead which is easier and significantly faster to use and does not rely on codegen.

In that case, this is actually blocked by https://github.com/NixOS/nixpkgs/issues/231513 unless someone wants to manually write and use a pnpm fetcher for the package (which would be fragile) or commit a `package.lock`. The latter, I think, was decided against.
