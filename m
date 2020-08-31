From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 31 Aug 2020 17:08:23 +0000
Message-ID: <96715.c683909299@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-683909299
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue is that in order to use multi-user installs on redhat based linux distributions, it seems you have to disable SELinux
