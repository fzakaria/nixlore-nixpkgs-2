From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovimUtils: put customRC before plugins
Date: Thu, 27 May 2021 09:08:15 +0000
Message-ID: <124577.c849470378@nixpkgs.nixlore.dev>
In-Reply-To: <124577@nixpkgs.nixlore.dev>
References: <124577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124577#issuecomment-849470378
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

customRc should go after plugins (as it's usually done in a vim config). You can use beforePlugin if you want to pass a config before the plugins..
