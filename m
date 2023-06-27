From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: add WEBHOOK_URL environment variable
Date: Tue, 27 Jun 2023 21:06:22 +0000
Message-ID: <240189.r1501851202@nixpkgs.nixlore.dev>
In-Reply-To: <240189@nixpkgs.nixlore.dev>
References: <240189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240189#pullrequestreview-1501851202
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you still want to add a generic way take a look at https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/continuous-integration/woodpecker/server.nix#L18-L32 
most things are already defined at least once in nixpkgs you can easily find those by grepping through your local repo with something like ripgrep 

If you don't want to add a generic way, then this this looks fine to me.
