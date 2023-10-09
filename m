From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueman: fix cross-compilation
Date: Mon, 09 Oct 2023 20:03:03 +0000
Message-ID: <259941.c1753667546@nixpkgs.nixlore.dev>
In-Reply-To: <259941@nixpkgs.nixlore.dev>
References: <259941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259941#issuecomment-1753667546
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit message says

> blueman also needs `iproute2` as host dependency, thus add it there too.

but patch *moves* iproute2 from buildInputs to nativeBuildInputs. Are we sure it's not needed as a runtime dependency as well?
