From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {montserrat,b612}: fix build
Date: Sun, 13 Nov 2022 03:39:22 +0000
Message-ID: <200953.c1312631077@nixpkgs.nixlore.dev>
In-Reply-To: <200953@nixpkgs.nixlore.dev>
References: <200953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200953#issuecomment-1312631077
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok let's be honest here... I definitely prefer using `mkDerivation`, it's clearer and you just copy what you need instead of copying everything and removing everything except the `share` directory.
