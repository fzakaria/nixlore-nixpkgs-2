From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.zipp: fix cross compile
Date: Thu, 30 Jun 2022 13:41:49 +0000
Message-ID: <179661.c1171235977@nixpkgs.nixlore.dev>
In-Reply-To: <179661@nixpkgs.nixlore.dev>
References: <179661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179661#issuecomment-1171235977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a problem which all packages that use setuptools-scm have. We should add setuptools there to I think proagatedNativeBuildInputs.
