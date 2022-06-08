From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dropbox: Re-add setuptools to propagatedBuildInputs
Date: Wed, 08 Jun 2022 15:26:56 +0000
Message-ID: <176913.c1150068478@nixpkgs.nixlore.dev>
In-Reply-To: <176913@nixpkgs.nixlore.dev>
References: <176913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176913#issuecomment-1150068478
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I would've thought something like that, but since `setuptools` is mentioned explicitly in the manual as a dependency that is checked I wonder if there's a bug lurking somewhere.

Ah, here we are https://github.com/NixOS/nixpkgs/issues/133032 .
