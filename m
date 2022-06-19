From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bintray/JCenter are going offline on 1st of May
Date: Sun, 19 Jun 2022 19:38:07 +0000
Message-ID: <111896.c1159798430@nixpkgs.nixlore.dev>
In-Reply-To: <111896@nixpkgs.nixlore.dev>
References: <111896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111896#issuecomment-1159798430
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last issue in `pkgs/applications/editors/eclipse/plugins.nix` concerns `bytecode-outline`. I tried to fix it but failed. According to this blog post https://javaclipse.blogspot.com/2020/11/my-main-update-site-moved.html the site has moved to https://raw.githubusercontent.com/iloveeclipse/plugins/latest/ but I am only getting HTTP 400 and 404. I opened an issue about it https://github.com/iloveeclipse/plugins/issues/4.
