From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 19:04:35 +0000
Message-ID: <179136.c2187221868@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187221868
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are you talking about? It does work for expressions outside of Nixpkgs; I wrote one in order to verify how it worked before editing the article. Obviously it involved an `import` to get things like `buildDotnetModule`. The way you run the script is the same, it's just whatever attribute path you'd normally use + `.fetch-deps`, since it's in `passthru`. If your expression isn't nested then it's just `-A fetch-deps`.

The advantage is that it's all automated, even identifying and overwriting the file passed for `nugetDeps`.

You're asserting that your experience matches everyone else's and that the documentation is therefore incorrect, but no-one else has spoken up about it.
