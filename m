From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix cross-compilation
Date: Tue, 29 Mar 2022 09:01:50 +0000
Message-ID: <166199.c1081614759@nixpkgs.nixlore.dev>
In-Reply-To: <166199@nixpkgs.nixlore.dev>
References: <166199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166199#issuecomment-1081614759
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And, gobject-introspection is not really designed to be used in cross compilations, in short, even if it build, we can not build packages that depends on it. Then what's the point of fixing it in the first place?
