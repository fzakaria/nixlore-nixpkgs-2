From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mtxclient, nheko fail to build on aarch64-linux
Date: Fri, 20 Jan 2023 12:55:35 +0000
Message-ID: <211758.c1398339856@nixpkgs.nixlore.dev>
In-Reply-To: <211758@nixpkgs.nixlore.dev>
References: <211758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211758#issuecomment-1398339856
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely due to us using outdated gcc (gcc9) on aarch64-linux. The story is complicated, but is being addressed.
