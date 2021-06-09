From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-re2: init at 0.1.20210601
Date: Wed, 09 Jun 2021 13:37:02 +0000
Message-ID: <99938.c857701212@nixpkgs.nixlore.dev>
In-Reply-To: <99938@nixpkgs.nixlore.dev>
References: <99938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99938#issuecomment-857701212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apologies for the extremely long delay.
> 
> @SuperSandro2000 I resolved the merge conflict and bumped the version to the latest (0.1.20210601). I'm not sure if the Python 2 build failure is still a problem, as I don't think hydra still builds that set anymore anyway. But if it is a problem, how should I go about excluding Python 2 for this package?

It is excluded now. You can disable certain versions with ``disabled = pythonAtLeast "3.6"``.
