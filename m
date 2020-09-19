From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 12:22:43 +0000
Message-ID: <89731.c695206755@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695206755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many packages fail to evaluate because openjdk14.jre doesn't exist (adding it to passthru doesn't work either because there's no jre directory now...).

Now I remember why I stopped working on this - What bothered me even more then the attributes' names was that later jdk versions here in Nixpkgs weren't split packages.

Still the work you are putting is absolutely valuable.
