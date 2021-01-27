From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to override kicad-unstable version
Date: Wed, 27 Jan 2021 10:05:10 +0000
Message-ID: <100045.c768176137@nixpkgs.nixlore.dev>
In-Reply-To: <100045@nixpkgs.nixlore.dev>
References: <100045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100045#issuecomment-768176137
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this may be a redundant statement at this point
but if you want to change where the package gets the source code, you need to override `kicad.base.src` or `kicad.libraries.[library you want to change].src`
