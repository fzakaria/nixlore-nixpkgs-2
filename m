From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: Bad configuration option: gssapikexalgorithms (on Fedora)
Date: Fri, 18 Feb 2022 07:35:28 +0000
Message-ID: <160527.c1044064035@nixpkgs.nixlore.dev>
In-Reply-To: <160527@nixpkgs.nixlore.dev>
References: <160527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160527#issuecomment-1044064035
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is probably that our openssh reads /etc for configuration. Maybe it shouldn't do that?
