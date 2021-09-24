From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Fri, 24 Sep 2021 22:38:13 +0000
Message-ID: <139312.c926954722@nixpkgs.nixlore.dev>
In-Reply-To: <139312@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#issuecomment-926954722
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am interested in unifying across ecosystems, but there are some
particulars with the R package repositories and I wonder how to handle
them with the vim-plugins update code. Firstly, the package index does
not provide sha256 hashes only md5, so we currently fetch each package
and hash it ourselves. Secondly the BIOC releases are against specific R
versions, and AFAIK the map between them is only queriable via the
BiocManager R package.
