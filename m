From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.brotli: fix build
Date: Thu, 12 Nov 2020 12:52:15 +0000
Message-ID: <103489.c726059078@nixpkgs.nixlore.dev>
In-Reply-To: <103489@nixpkgs.nixlore.dev>
References: <103489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103489#issuecomment-726059078
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to build fine for me, as is. How can I reproduce this?

I'm building this to test: `pkgs.nginx.override { modules = with pkgs.nginxModules; [
    brotli
]; }`
