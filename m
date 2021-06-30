From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zabbix.agent2: Collecting custom metrics with using 'UserParameter' does not work
Date: Wed, 30 Jun 2021 11:12:18 +0000
Message-ID: <128734.c871311639@nixpkgs.nixlore.dev>
In-Reply-To: <128734@nixpkgs.nixlore.dev>
References: <128734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128734#issuecomment-871311639
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could backport https://github.com/NixOS/nixpkgs/pull/126284 or you could add `systemd.services.zabbix-agent.path = [ pkgs.bash ];` to your configuration until `21.11` comes out.

Do you mind opening a backport PR where you cherry-pick the commit?
