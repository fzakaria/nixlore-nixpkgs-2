From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] famistudio: init source-built version
Date: Mon, 04 Dec 2023 01:22:21 +0000
Message-ID: <243238.c1837693671@nixpkgs.nixlore.dev>
In-Reply-To: <243238@nixpkgs.nixlore.dev>
References: <243238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243238#issuecomment-1837693671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not going to dig in the docs now but general advise is that we build from source and drop the binary variant if there is no use for it anymore. Simply means less packages and less confusion which one to choose.

The patching was an argument to do the binary variant in the past but if that is the only difference then we don't need to keep the binary variant. If it is unmaintable we can switch back anytime.
