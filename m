From: "RichiH" <RichiH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-10.1.0.linux-amd64.tar.gz: hash changed
Date: Wed, 30 Aug 2023 10:50:09 +0000
Message-ID: <251713.c1698931486@nixpkgs.nixlore.dev>
In-Reply-To: <251713@nixpkgs.nixlore.dev>
References: <251713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251713#issuecomment-1698931486
X-GitHub-Login: RichiH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kminehart We could also use suffices which SemVer considers void to have a different tarball name. 10.1.0.1 would also be an option.

While SemVer [deliberately does not support subpatches](https://github.com/semver/semver/issues/803) Grafana's build system supports them.
