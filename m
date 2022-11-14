From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headphones: 0.6.0-beta.5 -> 0.6.0
Date: Mon, 14 Nov 2022 03:58:33 +0000
Message-ID: <200987.c1313059904@nixpkgs.nixlore.dev>
In-Reply-To: <200987@nixpkgs.nixlore.dev>
References: <200987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200987#issuecomment-1313059904
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so that's always been the case. The app attempts to store its data files in its own directory, unless --datadir is passed as a command line option (which is what happens with the nixos service).

Would it be better to wrap the program that will set the --datadir to /var/lib/headphones or something, unless that argument is passed in?
