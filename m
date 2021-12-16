From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uhttpmock: fix cross compilation
Date: Thu, 16 Dec 2021 01:51:59 +0000
Message-ID: <150833.c995367072@nixpkgs.nixlore.dev>
In-Reply-To: <150833@nixpkgs.nixlore.dev>
References: <150833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150833#issuecomment-995367072
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it builds, gobject-introspection is not actually found by the build system when crossing, and gir files are not generated, but that is not a critical problem.
