From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinelerra: unbreak the build (make compatible with gcc10)
Date: Thu, 11 Feb 2021 00:12:05 +0000
Message-ID: <112680.c777126044@nixpkgs.nixlore.dev>
In-Reply-To: <112680@nixpkgs.nixlore.dev>
References: <112680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112680#issuecomment-777126044
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, fair. :-) In the new force push, I moved pkg-config and some other seemingly safe autoconf-related inputs over to `nativeBuildInputs`. The binary still starts.
