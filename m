From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudioServerWrapper: inherit meta from rstudio
Date: Thu, 08 Dec 2022 16:52:55 +0000
Message-ID: <205122.c1343012509@nixpkgs.nixlore.dev>
In-Reply-To: <205122@nixpkgs.nixlore.dev>
References: <205122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205122#issuecomment-1343012509
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when building `rstudio-server` the binary is called `rstudio-server` : 
lrwxrwxrwx 1 root root 33 1970-01-01  rstudio-server -> ../lib/rstudio/bin/rstudio-server
but building rstudioServerWrapper, we get:
`rserver` and `rsession` executables, which ones are correct
