From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxMainline: 1.25.1 -> 1.25.2
Date: Wed, 16 Aug 2023 18:15:25 +0000
Message-ID: <249536.c1681072214@nixpkgs.nixlore.dev>
In-Reply-To: <249536@nixpkgs.nixlore.dev>
References: <249536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249536#issuecomment-1681072214
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need for quictls now. Read more here - https://www.nginx.com/blog/nginx-plus-r30-released/ . Some of the information also applies to open nginx source code.
But at the moment, the native implementation of QUIC in Nginx does not support some features, such as 0-RTT. This still requires a build using quicktls.
