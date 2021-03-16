From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user configuration broken after system update, makes session fail
Date: Tue, 16 Mar 2021 23:39:44 +0000
Message-ID: <114140.c800683584@nixpkgs.nixlore.dev>
In-Reply-To: <114140@nixpkgs.nixlore.dev>
References: <114140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114140#issuecomment-800683584
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1) This can still break, due to them suddenly not being available in a later generation
2) Maybe, but why not better documenting it?
3) Agreed, to drastical. Also, home-manager etc. are using this to manage enabled units there
4) I /think/ home manager also does that.

Maybe parts of this can be solved by documenting things cleaner (already done in https://github.com/NixOS/nixpkgs/pull/98661/files), and integrating some of the home-manager bits into nixpkgs?
