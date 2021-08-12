From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable ikheaders as optional module
Date: Thu, 12 Aug 2021 05:29:45 +0000
Message-ID: <126052.c897360128@nixpkgs.nixlore.dev>
In-Reply-To: <126052@nixpkgs.nixlore.dev>
References: <126052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126052#issuecomment-897360128
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I am wondering if we should just straight go to `CONFIG_DEBUG_INFO_BTF` https://www.brendangregg.com/blog/2020-11-04/bpf-co-re-btf-libbpf.html instead of shipping headers.
