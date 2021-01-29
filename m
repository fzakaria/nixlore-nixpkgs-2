From: "afix-space" <afix-space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fresh install - Error: Command "upgrade" is not defined.
Date: Fri, 29 Jan 2021 17:48:00 +0000
Message-ID: <111175.c769951642@nixpkgs.nixlore.dev>
In-Reply-To: <111175@nixpkgs.nixlore.dev>
References: <111175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111175#issuecomment-769951642
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it works for me too.
It must certainly come from the test.
` if [[ ! -e /var/lib/nextcloud/config/config.php ]]; then `
I'll check that later.
