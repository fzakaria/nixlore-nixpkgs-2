From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/wordpress: DB_PASSWORD not always set
Date: Sun, 15 Jan 2023 12:22:36 +0000
Message-ID: <210893.c1383137365@nixpkgs.nixlore.dev>
In-Reply-To: <210893@nixpkgs.nixlore.dev>
References: <210893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210893#issuecomment-1383137365
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should check what the Wordpress installer does in this case and if `define( 'DB_PASSWORD', null );` is usually written into `wp-config.php`
