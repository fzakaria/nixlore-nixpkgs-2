From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint does not play nice in a check derviation
Date: Thu, 24 Nov 2022 09:13:25 +0000
Message-ID: <202614.c1326159635@nixpkgs.nixlore.dev>
In-Reply-To: <202614@nixpkgs.nixlore.dev>
References: <202614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202614#issuecomment-1326159635
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think a `golangciLintHook` package could wrap this nicely. I would not add a build hook to the linter itself since this might draw in dependencies i.e. a go compiler.
