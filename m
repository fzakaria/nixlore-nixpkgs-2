From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.setuptools-scm: fix cross compile of dependents
Date: Thu, 30 Jun 2022 16:54:47 +0000
Message-ID: <179728.c1171461063@nixpkgs.nixlore.dev>
In-Reply-To: <179728@nixpkgs.nixlore.dev>
References: <179728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179728#issuecomment-1171461063
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @SuperSandro2000. You suggested using `propagatedNativeBuildInputs` in #179661. I found that didn't work, but `propagatedBuildInputs` did.
