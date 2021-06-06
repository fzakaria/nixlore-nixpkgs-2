From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim-utils: load plug / pathogen plugins before customRC
Date: Sun, 06 Jun 2021 14:24:56 +0000
Message-ID: <125911.c855407776@nixpkgs.nixlore.dev>
In-Reply-To: <125911@nixpkgs.nixlore.dev>
References: <125911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125911#issuecomment-855407776
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with you, reordering was an unintentional mistake. Any reason you use the plug implementation ? I am thinking of possibly getting rid of these alternative managers (or these could be moved away to a flake of some sort).

btw to avoid such mistakes, I've developed https://github.com/NixOS/nixpkgs/pull/124903 so feel free to review it if you have time.
