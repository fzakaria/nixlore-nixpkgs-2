From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix cross compilation
Date: Thu, 11 Feb 2021 17:59:42 +0000
Message-ID: <112695.c777680329@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695#issuecomment-777680329
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would building without gi, on cross and adding it to `buildInputs` work? Or not using `strictDeps` for now?
