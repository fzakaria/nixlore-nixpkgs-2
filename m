From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beautifulsoup4: remove lxml dependency on Darwin
Date: Fri, 17 Sep 2021 06:08:53 +0000
Message-ID: <138059.c921525705@nixpkgs.nixlore.dev>
In-Reply-To: <138059@nixpkgs.nixlore.dev>
References: <138059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138059#issuecomment-921525705
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy While that is true, this package didn't use lxml until latest version bump, and in that bump lxml dependency specifically broke build on Darwin.

@SuperSandro2000 @risicle I thought it might still be better to land this small change to make this package work until stdenv  patch lands.
