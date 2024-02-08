From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {ruby,neovim}: fix build with content-addressed derivations
Date: Thu, 08 Feb 2024 23:00:58 +0000
Message-ID: <258705.c1935067090@nixpkgs.nixlore.dev>
In-Reply-To: <258705@nixpkgs.nixlore.dev>
References: <258705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258705#issuecomment-1935067090
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we have `stdenv.cc` for neovim and `stdenv.cc.cc` for ruby, in `disallowedRequisites` ?
