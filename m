From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/attrsets: add concatMapAttrs
Date: Thu, 17 Nov 2022 15:44:09 +0000
Message-ID: <201527.c1318829863@nixpkgs.nixlore.dev>
In-Reply-To: <201527@nixpkgs.nixlore.dev>
References: <201527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201527#issuecomment-1318829863
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed `mapAttrsMulti` to `concatMapAttrs` and changed `filterMapAttrs` to a similar definition, also added a test for each
