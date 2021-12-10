From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] indicator-sound-switcher: init at 2.3.6
Date: Fri, 10 Dec 2021 23:19:38 +0000
Message-ID: <147413.c991368165@nixpkgs.nixlore.dev>
In-Reply-To: <147413@nixpkgs.nixlore.dev>
References: <147413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147413#issuecomment-991368165
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@legendofmiracles I know I am referencing the version attribute. The point is that I wanted to avoid using `rec` and instead use `let in`. This is mostly by principle since `rec` can often lead to infinite recursion and that it is an anti pattern according to https://nix.dev/anti-patterns/language#rec-expression
