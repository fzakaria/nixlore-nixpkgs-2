From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.ccache.packageNames forces derivation builds even when packages are unmodified
Date: Mon, 21 Mar 2022 20:39:01 +0000
Message-ID: <164900.c1074396289@nixpkgs.nixlore.dev>
In-Reply-To: <164900@nixpkgs.nixlore.dev>
References: <164900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164900#issuecomment-1074396289
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you could work around this by defining a package derived from qemu and then putting _that_ into the ccache list. I think otherwise it will be kind of hard to fix this issue.
