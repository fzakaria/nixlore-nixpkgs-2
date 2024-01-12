From: "stusmall" <stusmall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cooklang-chef
Date: Fri, 12 Jan 2024 22:24:52 +0000
Message-ID: <260025.c1890061680@nixpkgs.nixlore.dev>
In-Reply-To: <260025@nixpkgs.nixlore.dev>
References: <260025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260025#issuecomment-1890061680
X-GitHub-Login: stusmall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In any case, I see that cook-cli is the offical supported one, and cooklang-chef is a third party tool. After reviewing, I actually think cookcli is the one that should go into nixpkgs.

I had the same initial impression.  When I started digging in I saw that the two are fairly closely related and actually  have some interdependency.  IIRC the official cookcli depends on a crate inside chef for converting to markdown.  While one is official, chef is very popular and its maintainer is very active in the whole ecosystem.  I won't be surprised if eventually there is desire to have both packages.
