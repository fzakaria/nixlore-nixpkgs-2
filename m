From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: move dev things to extra output
Date: Mon, 16 May 2022 19:20:51 +0000
Message-ID: <170415.c1128046277@nixpkgs.nixlore.dev>
In-Reply-To: <170415@nixpkgs.nixlore.dev>
References: <170415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170415#issuecomment-1128046277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, e.g. in pmacct, we are explicitly setting incorrect header directory:

https://github.com/NixOS/nixpkgs/blob/72cb3780a57881aa2fc5e2268380d85de7ea2b4c/pkgs/tools/networking/pmacct/default.nix#L49

Even though the project should be able to find it automatically:

https://github.com/pmacct/pmacct/blob/6001e57ed316b9e0a441b724df0e22c64649c78f/configure.ac#L246
