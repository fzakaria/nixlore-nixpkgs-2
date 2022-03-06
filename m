From: "ianmjones" <ianmjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Sun, 06 Mar 2022 13:13:13 +0000
Message-ID: <162947.c1059960780@nixpkgs.nixlore.dev>
In-Reply-To: <162947@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#issuecomment-1059960780
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `meta.platforms` is to `lib.platforms.linux` because of the use of GTK, right?

:+1: 

Wails can work on macOS, but I've not used it there, and the dependencies are different. So at least for the time being it's safest to target just Linux. Maybe in the future I or someone else can add macOS as an option with switchable dependencies.

Thanks for the review @papojari, much appreciated.
