From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.myfitnesspal: fix build
Date: Mon, 26 Oct 2020 15:25:48 +0000
Message-ID: <101760.c716622075@nixpkgs.nixlore.dev>
In-Reply-To: <101760@nixpkgs.nixlore.dev>
References: <101760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101760#issuecomment-716622075
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the same, running `nix-build -A myfitnesspal` works just fine, nixpkgs-review fails. If push comes to shove, drop the all-packages reference, we're here to fix the build, improving it would be a bonus.
