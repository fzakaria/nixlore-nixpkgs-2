From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: add statements option to replace initialDatabases, ensureDatabases, and ensureUsers options
Date: Mon, 03 Aug 2020 12:14:06 +0000
Message-ID: <94048.c667989419@nixpkgs.nixlore.dev>
In-Reply-To: <94048@nixpkgs.nixlore.dev>
References: <94048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94048#issuecomment-667989419
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin you can't scope a `let` across modules like that or provide a variable to `mysql/mariadb` for authentication plugin types so I don't see a great way to achieve this... only several less than ideal ways.
