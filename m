From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: add librsvg
Date: Fri, 28 Aug 2020 22:46:04 +0000
Message-ID: <96552.c683177778@nixpkgs.nixlore.dev>
In-Reply-To: <96552@nixpkgs.nixlore.dev>
References: <96552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96552#issuecomment-683177778
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you are overriding `buildCommand` so the generic builder is not used and setup hooks will not run. See also https://github.com/NixOS/nixpkgs/issues/84913
