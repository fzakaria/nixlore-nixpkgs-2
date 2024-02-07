From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildDotnetModule: point fetch-deps at module's deps file by default
Date: Wed, 07 Feb 2024 08:27:46 +0000
Message-ID: <218849.c1931517202@nixpkgs.nixlore.dev>
In-Reply-To: <218849@nixpkgs.nixlore.dev>
References: <218849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218849#issuecomment-1931517202
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you post the exact error? If `nugetDeps = null;`, `lib.isPath` should return false and a tmpdir should be used.
