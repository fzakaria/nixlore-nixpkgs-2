From: "justin-sleep" <justin-sleep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Integrated keyboard doesn't work on Braswell device
Date: Wed, 27 Oct 2021 20:47:30 +0000
Message-ID: <143223.c953298594@nixpkgs.nixlore.dev>
In-Reply-To: <143223@nixpkgs.nixlore.dev>
References: <143223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143223#issuecomment-953298594
X-GitHub-Login: justin-sleep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From [the discussion on the kernel bug tracker](https://bugzilla.kernel.org/show_bug.cgi?id=194945#c95), I think that it needs to be built in. I've verified that `modprobe pinctrl-cherryview` doesn't resolve the issue.
