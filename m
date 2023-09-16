From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: remove reference to buildPlatform awk
Date: Sat, 16 Sep 2023 00:41:14 +0000
Message-ID: <255393.c1722081993@nixpkgs.nixlore.dev>
In-Reply-To: <255393@nixpkgs.nixlore.dev>
References: <255393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255393#issuecomment-1722081993
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be 0 rebuilds for non-cross.
The flag has to be conditionally anyways, because otherwise we get an infinite recursion.
