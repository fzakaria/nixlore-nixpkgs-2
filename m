From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meme-bingo-web: fixed documentation for baseUrl option; updated meme-bingo-web
Date: Thu, 11 Jan 2024 21:43:06 +0000
Message-ID: <255383.c1888016395@nixpkgs.nixlore.dev>
In-Reply-To: <255383@nixpkgs.nixlore.dev>
References: <255383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255383#issuecomment-1888016395
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@donovanglover Yeah, the tests might've caught it, but the test would have needed to include a browser. If the tests are just requesting the URL which the form is also requesting, then it wouldn't have been found. Can you even do tests with displays?
