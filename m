From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beam-packages: move wxSupport arg up to package set, add beam_nox
Date: Mon, 25 Jan 2021 03:09:29 +0000
Message-ID: <107394.c766510819@nixpkgs.nixlore.dev>
In-Reply-To: <107394@nixpkgs.nixlore.dev>
References: <107394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107394#issuecomment-766510819
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid pulling in wxwidgets dependencies when it isn't necessary. Ideally we would of course be able to exclude *all* X stuff...
