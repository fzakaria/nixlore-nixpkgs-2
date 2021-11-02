From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbixWeb could not connect to a database
Date: Tue, 02 Nov 2021 12:05:00 +0000
Message-ID: <144104.c957399426@nixpkgs.nixlore.dev>
In-Reply-To: <144104@nixpkgs.nixlore.dev>
References: <144104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144104#issuecomment-957399426
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your password ends up in the nix store and is readable by any user on the OS. Then you commit your configuration to github and the situation worsens. Unfortunately we must avoid `password` options in NixOS.
