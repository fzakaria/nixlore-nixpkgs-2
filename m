From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: Use BinaryBuilder for build
Date: Tue, 17 Jan 2023 00:48:57 +0000
Message-ID: <211162.c1384704918@nixpkgs.nixlore.dev>
In-Reply-To: <211162@nixpkgs.nixlore.dev>
References: <211162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211162#issuecomment-1384704918
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the binary builder would essentially make `julia_18` another `julia_18-bin`, negativing the point of a source build. For running julia on darwin, there is https://github.com/NixOS/nixpkgs/pull/205584.
