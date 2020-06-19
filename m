From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: require vendorSha256 to be set in packages
Date: Fri, 19 Jun 2020 04:31:01 +0000
Message-ID: <89454.c646428690@nixpkgs.nixlore.dev>
In-Reply-To: <89454@nixpkgs.nixlore.dev>
References: <89454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89454#issuecomment-646428690
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derp - just found a bug with this. If this is required, you have to set

vendorSha256=null
modSha256="..."

So we're breaking existing users of modSha256 :(
