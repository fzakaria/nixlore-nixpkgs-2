From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Sat, 31 Oct 2020 20:31:50 +0000
Message-ID: <101964.c719984959@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-719984959
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`babashka` doesn't seem to depend on python but it uses `graalvm` which expression is quite big (and not up to date, but I prefer to ping @volth or @hlolli to patch this one)
