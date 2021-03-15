From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview4: 4.8.0 -> 4.8.1
Date: Mon, 15 Mar 2021 02:22:54 +0000
Message-ID: <114981.c799046171@nixpkgs.nixlore.dev>
In-Reply-To: <114981@nixpkgs.nixlore.dev>
References: <114981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114981#issuecomment-799046171
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC that header should be compiled by `glib-compile-resources` so either that is not done or dependency is not properly declared in the build system so there is a race. Was this a regression?
