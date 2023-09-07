From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: append /run/wrappers/bin to tramp-remote-path
Date: Thu, 07 Sep 2023 03:53:51 +0000
Message-ID: <252610.c1709437099@nixpkgs.nixlore.dev>
In-Reply-To: <252610@nixpkgs.nixlore.dev>
References: <252610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252610#issuecomment-1709437099
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW， `ping` is not a good example on modern systems (with systemd-243 or newer) where `ping` does not need any privilege.  A related PR https://github.com/NixOS/nixpkgs/pull/253764.

So I suggest changing the example in the commit message or just removing it since the motivation of this PR is pretty clear by itself.
