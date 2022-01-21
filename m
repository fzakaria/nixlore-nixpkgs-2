From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: init at 1.12.6
Date: Fri, 21 Jan 2022 15:09:22 +0000
Message-ID: <155390.c1018594752@nixpkgs.nixlore.dev>
In-Reply-To: <155390@nixpkgs.nixlore.dev>
References: <155390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155390#issuecomment-1018594752
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please reenable the tests you deemed slow - they are not connecting to the network.

Interesting, I was seeing connection errors from trying to download setuptools in the sandbox.

I went through them one by one, looking at the tracebacks to see what the issue was and in all of those I deemed slow was because there were multiple attempts to connect to pypi to download setuptools.

In any event, glad this worked out.
