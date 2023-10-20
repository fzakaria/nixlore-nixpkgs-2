From: "Fructokinase" <Fructokinase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter android cannot build
Date: Fri, 20 Oct 2023 02:49:18 +0000
Message-ID: <260278.c1771993756@nixpkgs.nixlore.dev>
In-Reply-To: <260278@nixpkgs.nixlore.dev>
References: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278#issuecomment-1771993756
X-GitHub-Login: Fructokinase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found a working solution for all of the issues above. @DanTup `snapshots/analysis_server.dart.snapshot` is there but is now under `<FLUTTER_ROOT>/bin/cache/dart-sdk/bin/snapshots` so `ln -sf $out/bin/cache/dart-sdk/bin/snapshots $out/bin/snapshots` this should fix it. But perhaps there are other things dart-sdk/bin that I am missing.

I'm not familiar with dart so hoping you can pitch in.
