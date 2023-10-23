From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Mon, 23 Oct 2023 09:26:37 +0000
Message-ID: <202488.c1774782386@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1774782386
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I thought I had sent this comment last week, but apparently I didn't. Anyways, here we go:

>  Fix tests known to be broken by this PR 

Haven't looked through all, but e.g. `openssh` is only broken because of the underscores in the hostnames. I totally forgot about this, but given that resolved prohibits this, we should drop it entirely from the testing framework.
