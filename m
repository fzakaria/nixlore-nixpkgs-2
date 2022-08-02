From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.boogie: 2.4.1 -> 2.15.7
Date: Tue, 02 Aug 2022 16:57:23 +0000
Message-ID: <184021.c1202987981@nixpkgs.nixlore.dev>
In-Reply-To: <184021@nixpkgs.nixlore.dev>
References: <184021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184021#issuecomment-1202987981
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus How about we keep Boogie 2.4.1 under the attribute `Boogie_2_4` and have dafny depend on that, while users who install `pkgs.boogie` will get 2.15? I really don't want to break dafny.
