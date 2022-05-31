From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php drops mysqli plugin after several httpd reloads
Date: Tue, 31 May 2022 19:06:10 +0000
Message-ID: <175630.c1142540498@nixpkgs.nixlore.dev>
In-Reply-To: <175630@nixpkgs.nixlore.dev>
References: <175630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175630#issuecomment-1142540498
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this bug happens, there is no longer a "mysqli" section (nor "mysqlnd") in the output of phpinfo().
