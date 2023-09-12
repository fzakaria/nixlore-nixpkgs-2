From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] saxon-he: 9.9.0.1 -> 11.5
Date: Tue, 12 Sep 2023 03:36:54 +0000
Message-ID: <219753.r1621176030@nixpkgs.nixlore.dev>
In-Reply-To: <219753@nixpkgs.nixlore.dev>
References: <219753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219753#pullrequestreview-1621176030
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

##### Reviewed points

- [x] package name fits guidelines
- [x] package version fits guidelines - not the latest release anymore
- [x] package build on x86_64-linux - yes
- [x] executables tested on x86_64-linux - tested bin/saxon-he (`net.sf.saxon.Transform`) and also `net.sf.saxon.Query`.
- [x] all depending packages build - N/A
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed - N/A
- [x] patches that are remotely available are fetched rather than vendored - N/A

##### Possible improvements

Would it be possible to update again to [Saxon-HE 11.6](https://github.com/Saxonica/Saxon-HE/releases/tag/SaxonHE11-6)?

##### Comments

Thanks

Reviewed-by: rvl <rvl@users.noreply.github.com>
