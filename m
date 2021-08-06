From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having custom cpython is not possible without copy-pasting big chunk of nix repo
Date: Fri, 06 Aug 2021 22:18:27 +0000
Message-ID: <132417.c894546077@nixpkgs.nixlore.dev>
In-Reply-To: <132417@nixpkgs.nixlore.dev>
References: <132417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132417#issuecomment-894546077
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin, later I figured out I can override src attribute in the stock python derivation, but 
the ultimate goal is still not solved - to run jupyter on Mac Big Sur, because fixed python causes sporadic duplicated package errors. 
I updated the issue https://github.com/NixOS/nixpkgs/issues/117065#issuecomment-894485971

Though anyway my option is still the same python infrastructure doesn't look mature. 
Building logic is bound to specific versions. So building unreleased (3.11) master branch with patches is very inconvenient.
