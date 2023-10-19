From: "darichey" <darichey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter android cannot build
Date: Thu, 19 Oct 2023 06:48:54 +0000
Message-ID: <260278.c1770168637@nixpkgs.nixlore.dev>
In-Reply-To: <260278@nixpkgs.nixlore.dev>
References: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278#issuecomment-1770168637
X-GitHub-Login: darichey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can repro. I also believe the `FLUTTER_ROOT` issue may be related to https://github.com/Dart-Code/Dart-Code/issues/4800. Downgrading fixed that as well.
