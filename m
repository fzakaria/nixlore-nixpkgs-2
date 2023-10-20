From: "DanTup" <DanTup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter android cannot build
Date: Fri, 20 Oct 2023 07:56:34 +0000
Message-ID: <260278.c1772260744@nixpkgs.nixlore.dev>
In-Reply-To: <260278@nixpkgs.nixlore.dev>
References: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278#issuecomment-1772260744
X-GitHub-Login: DanTup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `snapshots/analysis_server.dart.snapshot` is there but is now under `<FLUTTER_ROOT>/bin/cache/dart-sdk/bin/snapshots`

I'm not sure I understand the difference - that last path is where I expected it to be (the Dart SDK is at `bin/cache/dart-sdk` and the snapshot is at `bin/snapshots/...` in the Dart SDK). It does not need to be in the `bin` folder of the Flutter SDK.
