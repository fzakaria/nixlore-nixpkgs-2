From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combined: toward less derivation references
Date: Fri, 31 Jul 2020 22:38:25 +0000
Message-ID: <94384.c667414466@nixpkgs.nixlore.dev>
In-Reply-To: <94384@nixpkgs.nixlore.dev>
References: <94384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94384#issuecomment-667414466
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I understand, disabling substitutes will completely disable Hydra caching. This is not expected to improve the download speeds.

If the number of references is too big, we could make full copies of the files instead of symlinks. But I'm not sure if Hydra is able to serve the big NAR's (#88045).
