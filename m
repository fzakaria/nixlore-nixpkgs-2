From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: should delay libvirtd service?
Date: Mon, 24 Apr 2023 18:12:50 +0000
Message-ID: <227636.c1520618613@nixpkgs.nixlore.dev>
In-Reply-To: <227636@nixpkgs.nixlore.dev>
References: <227636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227636#issuecomment-1520618613
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we can put it  `After=multi-user.target` without having a dependency loop
