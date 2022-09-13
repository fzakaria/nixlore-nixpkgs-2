From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kanidm: Add cacerts path to unixd service
Date: Tue, 13 Sep 2022 12:07:04 +0000
Message-ID: <189975.c1245319287@nixpkgs.nixlore.dev>
In-Reply-To: <189975@nixpkgs.nixlore.dev>
References: <189975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189975#issuecomment-1245319287
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tasqa Makes sense to me to backport this.

I'm against adding a package option to the module unless there is another kanidm package added to Nixpkgs.
If you want to override the kanidm package, overlays are a much better option.
