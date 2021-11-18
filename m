From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger: apple-silicon
Date: Thu, 18 Nov 2021 02:21:04 +0000
Message-ID: <142946.c972442026@nixpkgs.nixlore.dev>
In-Reply-To: <142946@nixpkgs.nixlore.dev>
References: <142946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142946#issuecomment-972442026
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem to be a problem reading a `boost::variant`. I had a quick look with a debugger but I didn't see anything obviously wrong. I also tried a minimal C++ program using `boost::variant` and it seemed to work as expected. My debug session, in case it helps: [gist](https://gist.github.com/thefloweringash/35ef66c7098530e9d83be0d3e8bca487).
