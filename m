From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: golangci-lint shells out to go
Date: Thu, 24 Nov 2022 09:10:53 +0000
Message-ID: <202592.c1326156631@nixpkgs.nixlore.dev>
In-Reply-To: <202592@nixpkgs.nixlore.dev>
References: <202592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202592#issuecomment-1326156631
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think golangci-lint should hardcode a compiler since people might easily want to switch out the used go version. We also don't hardcode specific compilers in other areas for the same reason. cc @zowoq 
Having to also specify a go compiler does not seem like big effort. One solution might be a wrapper around golangci-lint but this seems overkill.
