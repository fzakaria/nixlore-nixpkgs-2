From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.grc error regarding cat
Date: Wed, 01 Feb 2023 18:39:06 +0000
Message-ID: <208597.c1412540078@nixpkgs.nixlore.dev>
In-Reply-To: <208597@nixpkgs.nixlore.dev>
References: <208597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208597#issuecomment-1412540078
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Schweber

I can reproduce the problem now in a virtual machine. I'll try to fix the package and add an additional section to the NixOS wiki page on how to use plugins without Home Manager (by just putting them into environment.systemPackages)
