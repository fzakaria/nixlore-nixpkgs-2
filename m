From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNimPackage: add Security framework to all nim packages on darwin
Date: Wed, 12 Apr 2023 01:51:03 +0000
Message-ID: <225824.c1504413210@nixpkgs.nixlore.dev>
In-Reply-To: <225824@nixpkgs.nixlore.dev>
References: <225824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225824#issuecomment-1504413210
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer that this be fixed in the compiler wrapper rather than `buildNimPackage` because our compiler still wouldn't work outside of the `buildNimPackage` environment.
