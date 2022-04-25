From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: init at 2.3.1
Date: Mon, 25 Apr 2022 17:09:15 +0000
Message-ID: <169645.c1108827316@nixpkgs.nixlore.dev>
In-Reply-To: <169645@nixpkgs.nixlore.dev>
References: <169645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169645#issuecomment-1108827316
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-DCMAKE_SKIP_BUILD_RPATH=OFF` solved the issue with `help2man` generation. This PR can now be merged, I believe.
