From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbctl: init at 0.9
Date: Sun, 21 Aug 2022 20:54:14 +0000
Message-ID: <187771.c1221619180@nixpkgs.nixlore.dev>
In-Reply-To: <187771@nixpkgs.nixlore.dev>
References: <187771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187771#issuecomment-1221619180
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Foxboron @K900 There is a lot easier way to set it without doing anything to upstream. Therefore, I'm not certain it makes sense to do something else than document it. (see updated commit, I just `-X $packagePath.DatabasePath=$somethingElse`), we can make it configurable in Nix though. I assume there is a way to set an environment variable to influence ldflags in the original Makefile but I am not super knowlegeable about Go.
