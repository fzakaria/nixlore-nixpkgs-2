From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse: stop considering armv8a able to execute armv7l
Date: Sat, 04 Feb 2023 13:33:01 +0000
Message-ID: <211950.c1416752389@nixpkgs.nixlore.dev>
In-Reply-To: <211950@nixpkgs.nixlore.dev>
References: <211950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211950#issuecomment-1416752389
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsCross.armv7l-hf-multiplatform.hello` tries to execute armv7l code during checkPhase. That would be prevented if armv8 wasn't considered able to execute armv7l.
