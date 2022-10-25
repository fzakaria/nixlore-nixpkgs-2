From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lf: fix panic error on systems where user is not in /etc/passwd
Date: Tue, 25 Oct 2022 14:41:07 +0000
Message-ID: <196614.c1290665514@nixpkgs.nixlore.dev>
In-Reply-To: <196614@nixpkgs.nixlore.dev>
References: <196614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196614#issuecomment-1290665514
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh ! Maybe the MacOS pure-go implementation of `os/user` cannot do anything more than looking at the `$USER` env variable...
Is it possible to set this option when not using darwin ?
