From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Wed, 24 Nov 2021 16:41:00 +0000
Message-ID: <143836.c978045999@nixpkgs.nixlore.dev>
In-Reply-To: <143836@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#issuecomment-978045999
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One minor note if you look at the darwin build, current master's `openjdk17` actually points to openjdk16 on Darwin... I was hoping this PR would resolve this, but currently it just disables that package altogether 😅
