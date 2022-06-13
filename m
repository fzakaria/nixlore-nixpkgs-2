From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Mon, 13 Jun 2022 19:33:09 +0000
Message-ID: <101229.c1154350224@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1154350224
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@burdiyan, Randy's done some work in #176661 to make it possible to use the 11.0.1 SDK on x86_64-darwin too. Longer-term the plan is to provide all recent SDKs in a similar fashion. The idea would be that we can build packages with a newer SDK if there's no alternative solution.

Maybe this can help you smooth out the differences between the platforms?
