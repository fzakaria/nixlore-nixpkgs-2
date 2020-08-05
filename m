From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications segfaults
Date: Wed, 05 Aug 2020 15:40:12 +0000
Message-ID: <94645.c669266597@nixpkgs.nixlore.dev>
In-Reply-To: <94645@nixpkgs.nixlore.dev>
References: <94645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94645#issuecomment-669266597
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the actual cause of the issue: my home-manager was out of sync. It does not start using flakes out of the box.
