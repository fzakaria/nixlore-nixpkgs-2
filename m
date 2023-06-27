From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add perl to supported providers
Date: Tue, 27 Jun 2023 23:09:29 +0000
Message-ID: <240082.c1610338647@nixpkgs.nixlore.dev>
In-Reply-To: <240082@nixpkgs.nixlore.dev>
References: <240082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240082#issuecomment-1610338647
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withPerl = true;` still fails for me, I think we need to package https://github.com/jacquesg/p5-Neovim-Ext
