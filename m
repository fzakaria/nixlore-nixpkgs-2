From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Overriding user-agent used by fetchurl
Date: Tue, 22 Sep 2020 11:47:44 +0000
Message-ID: <90034.c696669985@nixpkgs.nixlore.dev>
In-Reply-To: <90034@nixpkgs.nixlore.dev>
References: <90034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90034#issuecomment-696669985
X-GitHub-Login: gdamjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shouldn't be enough to just add quotes around `$curlOpts` here:

https://github.com/NixOS/nixpkgs/blob/06b27898a4563ef2e0e653fd78f76b77c31820ff/pkgs/build-support/fetchurl/builder.sh#L26
