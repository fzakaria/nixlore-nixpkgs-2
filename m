From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: install info files serially
Date: Tue, 13 Jun 2023 12:19:06 +0000
Message-ID: <229898.c1589192353@nixpkgs.nixlore.dev>
In-Reply-To: <229898@nixpkgs.nixlore.dev>
References: <229898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229898#issuecomment-1589192353
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableParallelInstalling = false;` is probably the best non-invasive alternative we have compared to serial build :(
