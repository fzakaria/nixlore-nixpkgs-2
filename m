From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portaudio: reinstate -Wno-error=implicit-const-int-float-conversion
Date: Fri, 27 Aug 2021 17:30:39 +0000
Message-ID: <131550.c907360521@nixpkgs.nixlore.dev>
In-Reply-To: <131550@nixpkgs.nixlore.dev>
References: <131550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131550#issuecomment-907360521
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, something like `substituteInPlace <makefile> --replace "-Werror" "" `
