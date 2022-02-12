From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.22.6 -> 1.23.3
Date: Sat, 12 Feb 2022 11:11:09 +0000
Message-ID: <159507.c1037146794@nixpkgs.nixlore.dev>
In-Reply-To: <159507@nixpkgs.nixlore.dev>
References: <159507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159507#issuecomment-1037146794
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that 1.23 will be the last release to support docker-shim; which is what the kubernetes NixOS module is still currently using. (See https://kubernetes.io/blog/2020/12/02/dockershim-faq/ for more info)
> 
> For the bump to 1.24 we will need to move to a CRI runtime like CRI-O or containerd. Both are packaged in nixpkgs already.

Moved to `containerd` a while ago.
