From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 02:05:44 +0000
Message-ID: <168745.c1105928825@nixpkgs.nixlore.dev>
In-Reply-To: <168745@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#issuecomment-1105928825
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cudatoolkit somehow is still part of the build closure (but not runtime closure)

Huh that's very odd! I wonder if there's a way to debug the build time dependency graph?
