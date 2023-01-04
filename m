From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-assume-role: init at 0.3.2
Date: Wed, 04 Jan 2023 22:10:02 +0000
Message-ID: <208952.c1371488211@nixpkgs.nixlore.dev>
In-Reply-To: <208952@nixpkgs.nixlore.dev>
References: <208952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208952#issuecomment-1371488211
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, if it is not man, user will have to do `ls ~/.nix-profile/share/doc` or equivalent.

Please install into `$out/share/doc/$name` instead of `$out/share/doc/$pname`. This way documentation of different versions is co-installable. Not that it is very relevant for this package, but for consistency. Also please add `outputs = [ "out" "doc" ]`.
