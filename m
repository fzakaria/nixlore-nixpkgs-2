From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flutter android cannot build
Date: Wed, 08 Nov 2023 14:06:04 +0000
Message-ID: <260278.c1801958983@nixpkgs.nixlore.dev>
In-Reply-To: <260278@nixpkgs.nixlore.dev>
References: <260278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260278#issuecomment-1801958983
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I basically know nothing about flutter and android dev but I wanted to start a project.
I have the same error doing `flutter create..` `flutter build apk`.

After investigating, I'm pretty sure the issue comes from this PR: https://github.com/flutter/flutter/pull/123511

I don't really know how to move forward with that, but I'm hoping that might save some investigation time.
