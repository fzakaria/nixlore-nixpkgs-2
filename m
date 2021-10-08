From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman machine VM fails to start on MacOS due to gvproxy runtime path resolution
Date: Fri, 08 Oct 2021 23:57:32 +0000
Message-ID: <141041.c939183539@nixpkgs.nixlore.dev>
In-Reply-To: <141041@nixpkgs.nixlore.dev>
References: <141041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141041#issuecomment-939183539
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't do anything to fix this here, would need to happen upstream.

It also has other problems on darwin (e.g. store paths get written to the vm config and break when GCed) so I've been thinking that we should remove the wrapper as it isn't working as intended. https://github.com/NixOS/nixpkgs/pull/141061
