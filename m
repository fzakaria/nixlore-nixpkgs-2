From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dicts: add Dutch dictionary
Date: Fri, 04 Jun 2021 22:13:45 +0000
Message-ID: <125729.c855037979@nixpkgs.nixlore.dev>
In-Reply-To: <125729@nixpkgs.nixlore.dev>
References: <125729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125729#issuecomment-855037979
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i added `runHook preInstall` to mkDict `installPhase` because otherwise the files would be named wrong and would not work in libreoffice for example
