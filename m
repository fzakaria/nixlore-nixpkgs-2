From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wine
Date: Mon, 25 Sep 2023 06:34:49 +0000
Message-ID: <257031.c1733006150@nixpkgs.nixlore.dev>
In-Reply-To: <257031@nixpkgs.nixlore.dev>
References: <257031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257031#issuecomment-1733006150
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jacekpoz my build works, you're gonna need to provide more info about how you attempted to build it, if you're passing a custom `supportFlags` you need to add `x11Support` parameter now.
