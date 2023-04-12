From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter vendorHashes are nondeterministic
Date: Wed, 12 Apr 2023 17:19:10 +0000
Message-ID: <211606.c1505642735@nixpkgs.nixlore.dev>
In-Reply-To: <211606@nixpkgs.nixlore.dev>
References: <211606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211606#issuecomment-1505642735
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should make a feature request (if there isn't one already) to add something similar to [`npm pack`](https://docs.npmjs.com/cli/v7/commands/npm-pack) or [`go mod vendor`](https://go.dev/ref/mod#vendoring) to Dart?

It's probably worth looking into how the `.pub-preload-cache` directory in newer Flutter SDK tarballs is generated. The `dart pub cache preload` command was added [here](https://github.com/dart-lang/pub/pull/3636).
