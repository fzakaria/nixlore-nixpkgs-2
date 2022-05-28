From: "jali-clarke" <jali-clarke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-pages: init at 2.1.11
Date: Sat, 28 May 2022 13:07:50 +0000
Message-ID: <174985.c1140258825@nixpkgs.nixlore.dev>
In-Reply-To: <174985@nixpkgs.nixlore.dev>
References: <174985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174985#issuecomment-1140258825
X-GitHub-Login: jali-clarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk we noticed that some of the files created by `elm-pages` are actually copied from the nix store and as a result are read-only.  I'll push a patch shortly to address this and then this will be ready to go.
