From: "debarshiray" <debarshiray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Toolbox
Date: Sat, 20 Feb 2021 10:07:01 +0000
Message-ID: <96115.c782599555@nixpkgs.nixlore.dev>
In-Reply-To: <96115@nixpkgs.nixlore.dev>
References: <96115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96115#issuecomment-782599555
X-GitHub-Login: debarshiray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See this [issue](https://github.com/containers/toolbox/issues/669). Seems
> that the reported issue occured when host and container
> glibc don't match. The toolbox binary gets bind-mounted
> into the fedora container, which may cause issues without
> the requisite store paths also being mounted.

Just a minor note. The actual issue is https://github.com/containers/toolbox/issues/529 See the related [commit](https://github.com/containers/toolbox/commit/6ad9c631806961f3382646e2a3529ddd00967971) for an explanation on how we solved it.

Ideas for better solutions welcome. :)
