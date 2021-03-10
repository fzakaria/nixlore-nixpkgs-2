From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: remove useless $new_k_luks
Date: Wed, 10 Mar 2021 22:12:42 +0000
Message-ID: <115832.c796211028@nixpkgs.nixlore.dev>
In-Reply-To: <115832@nixpkgs.nixlore.dev>
References: <115832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115832#issuecomment-796211028
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another thing that this does is removing the then unnecessary roundtrip through `rbtohex` and `hextorb`.
