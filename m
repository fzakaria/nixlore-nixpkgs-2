From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxwidgets: fix build
Date: Thu, 24 Mar 2022 15:17:37 +0000
Message-ID: <165630.c1077744284@nixpkgs.nixlore.dev>
In-Reply-To: <165630@nixpkgs.nixlore.dev>
References: <165630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165630#issuecomment-1077744284
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all uses are broken by themselves. For example, kicad is broken because of wxpython and poedit because of lucene++ :(
I'm working on fixing kicad at least.
