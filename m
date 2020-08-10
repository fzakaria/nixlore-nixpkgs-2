From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does system.nssModules force nscd?
Date: Mon, 10 Aug 2020 21:41:03 +0000
Message-ID: <95107.c671604063@nixpkgs.nixlore.dev>
In-Reply-To: <95107@nixpkgs.nixlore.dev>
References: <95107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95107#issuecomment-671604063
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why don't you really want nscd?

It will double-cache my DNS requests that are already cached by systemd-resolved
