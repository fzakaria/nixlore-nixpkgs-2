From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wordpress: DB_PASSWORD not always set
Date: Sun, 15 Jan 2023 12:39:09 +0000
Message-ID: <210893.c1383140747@nixpkgs.nixlore.dev>
In-Reply-To: <210893@nixpkgs.nixlore.dev>
References: <210893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210893#issuecomment-1383140747
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have not manually tested it, but as best as I can grok, they set whatever the user provides, so `define( 'DB_PASSWORD', "" );` seems more canonical?

https://github.com/WordPress/WordPress/blob/master/wp-admin/setup-config.php#L296
