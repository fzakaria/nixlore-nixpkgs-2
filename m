From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox module: unable to pass third-party native messaging hosts
Date: Thu, 20 Apr 2023 18:21:44 +0000
Message-ID: <227303.c1516759951@nixpkgs.nixlore.dev>
In-Reply-To: <227303@nixpkgs.nixlore.dev>
References: <227303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227303#issuecomment-1516759951
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can add all in-tree nativeMessagingHosts to nixpkgs.config.firefox so that nixos/firefox don't need to override extraNativeMessagingHosts.
