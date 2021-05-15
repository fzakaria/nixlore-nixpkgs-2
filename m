From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arc_unpacker: fix build
Date: Sat, 15 May 2021 19:31:58 +0000
Message-ID: <123091.c841712960@nixpkgs.nixlore.dev>
In-Reply-To: <123091@nixpkgs.nixlore.dev>
References: <123091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123091#issuecomment-841712960
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```diff
> +  buildInputs = [ boost libpng libjpeg zlib openssl libwebp ]
> +    ++ lib.optionals stdenv.isDarwin [ libiconv ];
> ```

This can also be done in another PR. Trying to get as much merged in as I can before staging-next gets merged
