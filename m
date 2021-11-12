From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zabbix: Support for 5.4
Date: Fri, 12 Nov 2021 16:20:37 +0000
Message-ID: <145502.c967241003@nixpkgs.nixlore.dev>
In-Reply-To: <145502@nixpkgs.nixlore.dev>
References: <145502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145502#issuecomment-967241003
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't allow breaking changes during a 6 month release cycle of NixOS - so we can't update `zabbix_latest` to a different major version for the next 6 months. This means we end up with an unsupported version of `zabbix` shortly into our release cycle.

What do you think about adding this to NUR?
