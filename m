From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: init at 0.3.1
Date: Sun, 23 Jul 2023 15:42:22 +0000
Message-ID: <234672.c1646872695@nixpkgs.nixlore.dev>
In-Reply-To: <234672@nixpkgs.nixlore.dev>
References: <234672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234672#issuecomment-1646872695
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loading secrets from files is ideal for agenix, and similar solutions. It's best practice to not have any secrets directly in config files because nix will likely put them in the world-readable /nix/store before activation. So I'm hoping the OAuth secret can also be configured as a file path as well!
