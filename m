From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix for #89057 - systemd and bacula fight
Date: Sun, 13 Dec 2020 14:02:24 +0000
Message-ID: <106689.c744012315@nixpkgs.nixlore.dev>
In-Reply-To: <106689@nixpkgs.nixlore.dev>
References: <106689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106689#issuecomment-744012315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, the right way to fix this sort of problem is to set StateDirectory, which tells systemd to make a directory writable by the service. Did you try that? If you haven’t, there are lots of examples of other services that use it that you could look at to see how to do it.
