From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.svglite: Fix nativeBuildInputs
Date: Wed, 30 Jun 2021 08:38:36 +0000
Message-ID: <128602.c871208591@nixpkgs.nixlore.dev>
In-Reply-To: <128602@nixpkgs.nixlore.dev>
References: <128602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128602#issuecomment-871208591
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You are sure this is not buildInputs?

@SuperSandro2000 No, I'm not sure. Either fixes the build. I thought it must be `nativeBuildInputs` because it's a C++ source file. But if this is wrong then I'm happy to open a PR to fix this.
