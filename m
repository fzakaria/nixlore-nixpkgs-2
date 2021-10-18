From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Mon, 18 Oct 2021 23:05:30 +0000
Message-ID: <142153.c946234539@nixpkgs.nixlore.dev>
In-Reply-To: <142153@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#issuecomment-946234539
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

falcon update breaks `python3Packages.hug`
https://github.com/hugapi/hug/blob/develop/requirements/common.txt
```
ERROR: Could not find a version that satisfies the requirement falcon==2.0.0 (from hug) (from versions: none)
ERROR: No matching distribution found for falcon==2.0.0
```
