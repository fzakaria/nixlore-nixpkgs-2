From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ricochet package doesn't launch
Date: Thu, 27 Jul 2023 13:16:23 +0000
Message-ID: <245239.c1653610448@nixpkgs.nixlore.dev>
In-Reply-To: <245239@nixpkgs.nixlore.dev>
References: <245239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245239#issuecomment-1653610448
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright ! i figured out the issue, qt just couldn't find the tor binary, so i added it to the qtwrapper and it's working fine now !
