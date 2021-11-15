From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Mon, 15 Nov 2021 23:33:51 +0000
Message-ID: <146157.c969437855@nixpkgs.nixlore.dev>
In-Reply-To: <146157@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#issuecomment-969437855
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should also depend on git, no? You should add it as a `buildInput` and then wrap mani to also find it at runtime. In case the user doesn't have git installed directly.
