From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-schema-for-humans: init at 0.27.0
Date: Fri, 01 Jan 2021 16:38:02 +0000
Message-ID: <108071.c753341589@nixpkgs.nixlore.dev>
In-Reply-To: <108071@nixpkgs.nixlore.dev>
References: <108071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108071#issuecomment-753341589
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for reviewing, @SuperSandro2000 

Tests that run offline are now being run by the package.

Breakage on python39 comes from the dependency `typing-inspect` which is not affected by this PR.
