From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: Add wordpressPackages
Date: Sat, 24 Sep 2022 18:33:19 +0000
Message-ID: <173622.c1257039154@nixpkgs.nixlore.dev>
In-Reply-To: <173622@nixpkgs.nixlore.dev>
References: <173622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173622#issuecomment-1257039154
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed

~~Strange if I run wp4nix from nixpkgs I get following error~~
```
2022/09/24 20:18:09 A worker just exited, 1 worker(s) remaining
2022/09/24 20:18:09 info https://plugins.svn.wordpress.org/jetpack/tags/11.3.2
2022/09/24 20:18:09 Cannot list https://plugins.svn.wordpress.org/jetpack/tags/11.3.2: exit status 1
<?xml version="1.0" encoding="UTF-8"?>
<info>
svn: E170013: Unable to connect to a repository at URL 'https://plugins.svn.wordpress.org/jetpack/tags/11.3.2'
svn: E120171: Error running context: An error occurred during SSL communication
2022/09/24 20:18:09 buildPkgQueueWorker: jobs queue empty, exiting
2022/09/24 20:18:09 A worker just exited, 0 worker(s) remaining
```
~~When building wp4nix locally it works fine :(~~
