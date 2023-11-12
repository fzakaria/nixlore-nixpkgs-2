From: "jceb" <jceb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Sun, 12 Nov 2023 13:50:28 +0000
Message-ID: <251995.c1807134797@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1807134797
X-GitHub-Login: jceb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you restore the `fakeroot` functionality and then add an overlay that allows users to select `proot` if they want to use it .. or select `fakeroot` on demand if fakeroot is enabled?
I'm not familiar with proot. What is the motivation for integrating it?
