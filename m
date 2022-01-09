From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: Unconditionally add checkInputs to nativeBuildInputs
Date: Sun, 09 Jan 2022 13:42:37 +0000
Message-ID: <154096.c1008300631@nixpkgs.nixlore.dev>
In-Reply-To: <154096@nixpkgs.nixlore.dev>
References: <154096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154096#issuecomment-1008300631
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably go about it by adding `checkInputs` to `nativeBuildInputs` unconditionally (with an explanatory comment). Alternately, we could add a meson option to disable tests, which would also get rid of the check.
