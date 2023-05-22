From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable tests for Halide; replace llvmPackages.stdenv with stdenv
Date: Mon, 22 May 2023 19:07:21 +0000
Message-ID: <224473.c1557773450@nixpkgs.nixlore.dev>
In-Reply-To: <224473@nixpkgs.nixlore.dev>
References: <224473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224473#issuecomment-1557773450
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stopped using the web browser and re-started the build of Halide. And yes it finished without errors.
I think we should skip the test 520 to avoid randomly breaking builds.
