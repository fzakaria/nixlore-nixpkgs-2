From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.73.1 -> 1.74.3
Date: Fri, 03 Feb 2023 10:26:59 +0000
Message-ID: <214314.c1415639834@nixpkgs.nixlore.dev>
In-Reply-To: <214314@nixpkgs.nixlore.dev>
References: <214314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214314#issuecomment-1415639834
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openvscode-server` is currently the only consumer of `nodejs-16_x-openssl_1_1`, may you check if we can migrate away from it. See https://github.com/NixOS/nixpkgs/issues/210452
