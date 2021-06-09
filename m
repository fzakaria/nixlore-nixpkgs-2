From: "ctrlcctrlv" <ctrlcctrlv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: mark as insecure
Date: Wed, 09 Jun 2021 16:59:21 +0000
Message-ID: <111579.c857869930@nixpkgs.nixlore.dev>
In-Reply-To: <111579@nixpkgs.nixlore.dev>
References: <111579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111579#issuecomment-857869930
X-GitHub-Login: ctrlcctrlv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the one I thought was invalid. I couldn't verify user's posted case, but thought of another. That's libsixel/libsixel#9.

So, both CVE-2020-11721 and CVE-2020-19668 are resolved. Please remove the insecure mark @dotlambda.
