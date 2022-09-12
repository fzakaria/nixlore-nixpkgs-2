From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Mon, 12 Sep 2022 17:43:29 +0000
Message-ID: <183072.c1244085005@nixpkgs.nixlore.dev>
In-Reply-To: <183072@nixpkgs.nixlore.dev>
References: <183072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183072#issuecomment-1244085005
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs, I'm testing this and unfortunately it turns out this is based on a commit after #185297 and that broke `binutils` on Darwin, which is a dependency of `stdenv`. Fix in #189894 though so if you base this off of a newer staging commit it should be fixed again and we can move this forward.
