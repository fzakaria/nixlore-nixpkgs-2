From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation: expose manualPages as a hidden option
Date: Tue, 07 Sep 2021 08:05:06 +0000
Message-ID: <136915.c914084405@nixpkgs.nixlore.dev>
In-Reply-To: <136915@nixpkgs.nixlore.dev>
References: <136915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136915#issuecomment-914084405
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm only talking about avoiding rebuilds when /share/man hasn't changed, say when you've modified the contents of a shell script in environment.systemPackages.

Ok, it's not super useful, but making this configurable doesn't cost us anything.

I have mixed feelings about adding invisible options: no one will probably ever use it without documentation. Why not make it a normal option and mention your motivations in the description?
