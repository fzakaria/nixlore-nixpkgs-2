From: "BD103" <BD103@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Dart Sass
Date: Fri, 28 Oct 2022 11:28:18 +0000
Message-ID: <144600.c1294882132@nixpkgs.nixlore.dev>
In-Reply-To: <144600@nixpkgs.nixlore.dev>
References: <144600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144600#issuecomment-1294882132
X-GitHub-Login: BD103
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, technically `nodePackages.sass` is compiled from dart-sass, but it is in a pure-Javascript form. One of the items in the [performance comparison](https://github.com/sass/dart-sass/blob/main/perf.md) is how the native executable of dart-sass is so much faster than the Javascript one.

The reason I created this was so that the native executable would be added to Nix packages.
