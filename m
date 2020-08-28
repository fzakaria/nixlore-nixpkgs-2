From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: add librsvg
Date: Fri, 28 Aug 2020 16:32:12 +0000
Message-ID: <96552.c682839555@nixpkgs.nixlore.dev>
In-Reply-To: <96552@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552#issuecomment-682839555
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this might not be right, I don't see `librsvg` being included in the ELF, may have to `patchelf --set-rpath`
