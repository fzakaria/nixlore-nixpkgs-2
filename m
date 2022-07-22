From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kotatogram-desktop fails to start while loading shared libraries
Date: Fri, 22 Jul 2022 07:08:31 +0000
Message-ID: <182426.c1192256455@nixpkgs.nixlore.dev>
In-Reply-To: <182426@nixpkgs.nixlore.dev>
References: <182426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182426#issuecomment-1192256455
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The right fix would be moving all tg_owt buildInputs to propagatedBuildInputs I guess as it's a static library
