From: "mt-caret" <mt-caret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Thu, 09 Mar 2023 14:51:12 +0000
Message-ID: <161431.c1462192296@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1462192296
X-GitHub-Login: mt-caret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mt-caret How are you accessing nvidia-smi? Was your snippet enough to expose nvidia-smi into the container? Or are you installing the nix package in the container?

Hey, sorry for the late response. I've set it up so that the host (NixOS) can run `nvidia-smi` fine, then I believe this snippet is enough to let the container (LXD ubuntu) run `nvidia-smi` fine. I'm not sure if it'll work with a NixOS-based LXD container, I haven't tried.
