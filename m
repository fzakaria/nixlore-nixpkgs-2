From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protoc-gen-es: init at 1.10.0, protoc-gen-connect-es: init at 1.4.0
Date: Sat, 14 Oct 2023 22:36:32 +0000
Message-ID: <243432.c1763198771@nixpkgs.nixlore.dev>
In-Reply-To: <243432@nixpkgs.nixlore.dev>
References: <243432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243432#issuecomment-1763198771
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for taking so long to get back to this. The ofborg log is still gone, but it looks like `packages/protoplugin/node_modules/typescript` still doesn't have `integrity`/`resolved` info?

I'm wondering if this is some sort of npm bug since i've seen a number of workspace packages without actual lock info like this...
