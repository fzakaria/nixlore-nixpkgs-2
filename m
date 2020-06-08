From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable jit support for rubyMinimal - to reduce closure size significantly
Date: Mon, 08 Jun 2020 12:50:24 +0000
Message-ID: <89445.c640582526@nixpkgs.nixlore.dev>
In-Reply-To: <89445@nixpkgs.nixlore.dev>
References: <89445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89445#issuecomment-640582526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to make `rubyMinimal` my `ruby` - with an overlay. The goal is to make the 1 or 2 pure ruby scripts I have on my system not pull `gcc`, as they do today.
