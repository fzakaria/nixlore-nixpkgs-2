From: "kminehart" <kminehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-10.1.0.linux-amd64.tar.gz: hash changed
Date: Tue, 29 Aug 2023 23:58:40 +0000
Message-ID: <251713.c1698296409@nixpkgs.nixlore.dev>
In-Reply-To: <251713@nixpkgs.nixlore.dev>
References: <251713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251713#issuecomment-1698296409
X-GitHub-Login: kminehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about this! Grafana's whole process for packaging and releasing has sort of grown into this amalgamous thing that has changed hands quite a lot over the years. In our effort to replace it with something more reproducible, we had to make a few hotfixes and re-deploy the 10.1.0 release a few times.

I don't think any of us knew that there was an expectation that the `tar.gz` packages we distribute wouldn't change, but it totally makes sense. My apologies about the inconvenience this caused; now that we know, we'll be more careful in the future not to overwrite previously released tarballs (or if we have to, we'll be sure to reach out beforehand).

If there's an interest in producing this tarball from source, we've made it a lot easier using https://github.com/grafana/grafana-build.

Thanks!
