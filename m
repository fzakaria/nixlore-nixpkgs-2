From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn-lock-converter: init at 0.0.2
Date: Mon, 15 May 2023 13:39:10 +0000
Message-ID: <231687.c1547878485@nixpkgs.nixlore.dev>
In-Reply-To: <231687@nixpkgs.nixlore.dev>
References: <231687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231687#issuecomment-1547878485
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please see #229475 how to package new cli tools.

I've seen this PR. I even mentioned it in the description. Please see my comment there. 

EDIT:
In contrast to what I said, it _is_ possible to package nodejs packages without a `package-lock.json`. I looked at https://github.com/NixOS/nixpkgs/pull/230158 and how @teutat3s packaged `node-manta` and transferred it to this package.

@SuperSandro2000 could you have another look? Thanks
