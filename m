From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amaranth: patch out use of deprecated jinja2 function
Date: Sat, 14 May 2022 18:32:01 +0000
Message-ID: <173053.c1126790981@nixpkgs.nixlore.dev>
In-Reply-To: <173053@nixpkgs.nixlore.dev>
References: <173053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173053#issuecomment-1126790981
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patches as simple as this are usually done better with a `substituteInPlace` call in a `postPatch` phase - it's far less fragile.
