From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pytomlpp: init at 0.3.5
Date: Mon, 10 May 2021 07:01:13 +0000
Message-ID: <122402.c836267023@nixpkgs.nixlore.dev>
In-Reply-To: <122402@nixpkgs.nixlore.dev>
References: <122402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122402#issuecomment-836267023
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i changed the `pythonOlder` check to `doCheck` as the dependency that's forcing python3 is a `checkInput`
i haven't tested the python2 version
