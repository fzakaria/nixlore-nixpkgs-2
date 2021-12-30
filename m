From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elmPackages - broken nodejs builds
Date: Thu, 30 Dec 2021 16:42:01 +0000
Message-ID: <152745.c1003102797@nixpkgs.nixlore.dev>
In-Reply-To: <152745@nixpkgs.nixlore.dev>
References: <152745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152745#issuecomment-1003102797
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You probably already know this, but in case it's helpful, I started bisecting this last night and just finished: 4c60ee3da1e3a9c2441ebeb1c755049555624924 is the first bad commit.
