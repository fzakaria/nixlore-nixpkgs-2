From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinelerra: unbreak the build (make compatible with gcc10)
Date: Wed, 10 Feb 2021 22:33:45 +0000
Message-ID: <112680.c777080689@nixpkgs.nixlore.dev>
In-Reply-To: <112680@nixpkgs.nixlore.dev>
References: <112680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112680#issuecomment-777080689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having pkg-config in buildInputs breaks cross compiling and moving it is save for end user applications. If it fails the build fails.
