From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMavenPackage: refactor
Date: Tue, 10 Oct 2023 19:07:54 +0000
Message-ID: <246393.c1756069070@nixpkgs.nixlore.dev>
In-Reply-To: <246393@nixpkgs.nixlore.dev>
References: <246393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246393#issuecomment-1756069070
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @wegank for helping on Matrix, the fix was: `mvnFetchExtraArgs = { preBuild = "something"; };`
