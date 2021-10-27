From: "dzlandis" <dzlandis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libatomic.so.1 not found
Date: Wed, 27 Oct 2021 20:21:32 +0000
Message-ID: <142065.c953279773@nixpkgs.nixlore.dev>
In-Reply-To: <142065@nixpkgs.nixlore.dev>
References: <142065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142065#issuecomment-953279773
X-GitHub-Login: dzlandis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some further research, I found that I need specifically`libatomic.so.1`.
Upon adding the package `gcc`, this issue was still not fixed.
![image](https://user-images.githubusercontent.com/49926644/139141057-64c06480-48f9-4023-8682-719206b1deb5.png)

Any help is greatly appreciated.
