From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okteta, yakuake and pygtk leak dev packages in runtime
Date: Wed, 04 May 2022 06:22:25 +0000
Message-ID: <170486.c1116967117@nixpkgs.nixlore.dev>
In-Reply-To: <170486@nixpkgs.nixlore.dev>
References: <170486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170486#issuecomment-1116967117
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh why do they use propagateBuildInputs in first place though? It doesn't look like those applications (except of pygtk of course) are used as buildInputs in other packages.
