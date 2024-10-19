From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt `mkDerivation` is slightly broken, redundant and should be deprecated
Date: Sat, 19 Oct 2024 07:47:21 +0000
Message-ID: <180841.c2423659515@nixpkgs.nixlore.dev>
In-Reply-To: <180841@nixpkgs.nixlore.dev>
References: <180841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180841#issuecomment-2423659515
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was very wrong. My regex only found the ones which were not called using `libsForQt5.callPackage`.

There are 652 usages if this GitHub search is to be believed:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%2F%5EmkDerivation%2F+AND+qt&type=code

🫠
