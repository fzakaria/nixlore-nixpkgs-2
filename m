From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaggle: unbreak, removing useless slugify dep
Date: Thu, 19 Nov 2020 08:21:15 +0000
Message-ID: <104178.c730209376@nixpkgs.nixlore.dev>
In-Reply-To: <104178@nixpkgs.nixlore.dev>
References: <104178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104178#issuecomment-730209376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe someone familiar with the Python ecosystem (like @FRidh?) could take a look at this and comment on whether this additional `--replace` makes sense?
> 
> Also, @freezeboy, if you use `kaggle`, please feel free to add yourself as a maintainer.

Slugify is python 2 only. I assume the python 3 version is python-slugify. https://github.com/Kaggle/kaggle-api/issues/299
