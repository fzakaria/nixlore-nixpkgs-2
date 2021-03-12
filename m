From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.importlib-resources: 3.3.1 -> 5.1.2
Date: Fri, 12 Mar 2021 22:48:32 +0000
Message-ID: <116090.c797799298@nixpkgs.nixlore.dev>
In-Reply-To: <116090@nixpkgs.nixlore.dev>
References: <116090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116090#issuecomment-797799298
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like this update might break compatibility with python2.7, which then causes problems for some packages that unfortunately still depend on python2.
