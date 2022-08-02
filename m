From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubectx: build fails on aarch64-darwin
Date: Tue, 02 Aug 2022 22:47:04 +0000
Message-ID: <182108.c1203286384@nixpkgs.nixlore.dev>
In-Reply-To: <182108@nixpkgs.nixlore.dev>
References: <182108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182108#issuecomment-1203286384
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach to pin go 1.17 here is wrong. The package just requires a bump of golang.org/x/sys.
