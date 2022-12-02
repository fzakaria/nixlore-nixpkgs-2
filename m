From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Fri, 02 Dec 2022 12:38:52 +0000
Message-ID: <201859.c1335172743@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1335172743
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could migrate `bisq-desktop` to latest `openjdk`/`javafx` supported version, `15` (also in EOL). I need to make changes to get `openjdk15` compile again in `nixpkgs`, it is broken right now. 

Also tested `bisq-desktop` with `openjdk17` but, of course, some JavaFX libraries crash.

I guess I'll need two PR, one for `openjdk15`, one for `bisq-desktop`. Is it ok?

cc: @emmanuelrosa
