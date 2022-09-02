From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.223 -> 1.1.248
Date: Fri, 02 Sep 2022 17:11:53 +0000
Message-ID: <187942.c1235733928@nixpkgs.nixlore.dev>
In-Reply-To: <187942@nixpkgs.nixlore.dev>
References: <187942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187942#issuecomment-1235733928
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IvarWithoutBones I see you have moved some code. Would be nicer if you respected the phases order.

Unpack => Patch => Configure => Build => Check => Install
