From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agdaPackages.standard-library: 1.3 -> 1.4
Date: Sun, 18 Oct 2020 17:55:20 +0000
Message-ID: <98199.c711334958@nixpkgs.nixlore.dev>
In-Reply-To: <98199@nixpkgs.nixlore.dev>
References: <98199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98199#issuecomment-711334958
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that for the next version, the standard library will use a versioning number scheme (see https://github.com/agda/agda-stdlib/commit/7ad6e06f697d9e0513b2b39502a8d8c033446a67). So instead of `standard-library`, the package name will be `standard-library-1.5`.

Should we make this `standard-library-1.4` to prevent some confusion over whether the `standard-library` link is the most recent one?
