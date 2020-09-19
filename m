From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 12:30:08 +0000
Message-ID: <89731.c695207415@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695207415
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now I remember why I stopped working on this - What bothered me even more then the attributes' names was that later jdk versions here in Nixpkgs weren't split packages.

I don't think there's any benefit to split the packages into jre and jdk.  The jdk stuff is surprisingly small, given that the jre nowadays includes a webkit build.
