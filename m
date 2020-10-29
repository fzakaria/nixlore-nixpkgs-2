From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entt: init at 3.5.2
Date: Thu, 29 Oct 2020 15:19:37 +0000
Message-ID: <102036.c718823933@nixpkgs.nixlore.dev>
In-Reply-To: <102036@nixpkgs.nixlore.dev>
References: <102036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102036#issuecomment-718823933
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand this error.  This looks like CMake is generating Makefiles that depend on `/bin/sh`?  `/bin/sh` isn't mentioned in the CMake of the source.
