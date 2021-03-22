From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash_5: don't rely on patch timestamps in build
Date: Mon, 22 Mar 2021 13:44:36 +0000
Message-ID: <117210.c804072379@nixpkgs.nixlore.dev>
In-Reply-To: <117210@nixpkgs.nixlore.dev>
References: <117210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117210#issuecomment-804072379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While that might usually be desirable, in this case we want to keep
> bootstrapping simple and directly use the `configure` from the package
> so we can avoid a dependency on automake.

Does this mean we can remove a dependency?
