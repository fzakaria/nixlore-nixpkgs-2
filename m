From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: avoid LD_LIBRARY_PATH leaks
Date: Mon, 09 Oct 2023 15:21:03 +0000
Message-ID: <257890.c1753214182@nixpkgs.nixlore.dev>
In-Reply-To: <257890@nixpkgs.nixlore.dev>
References: <257890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257890#issuecomment-1753214182
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this works, thank you!

Some other fixes I've tried would run Rider just fine but fail to build anything as they'd conflict with Dotnet loaded from a devshell, but this seems to work well even in that scenario. I've managed to successfully build a project with this :)
