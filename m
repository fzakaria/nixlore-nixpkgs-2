From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq setupHook searches paths of the form $prefix/lib/coq/$version which is not standard
Date: Mon, 08 Mar 2021 17:04:05 +0000
Message-ID: <113695.c792904871@nixpkgs.nixlore.dev>
In-Reply-To: <113695@nixpkgs.nixlore.dev>
References: <113695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113695#issuecomment-792904871
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the aim was to be able to install (`nix-env -i`) one library for several versions of Coq at the same time. But there might be little motivation to do so…
