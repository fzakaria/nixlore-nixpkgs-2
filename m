From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 22.0.4 -> 22.1.1
Date: Wed, 04 May 2022 05:55:52 +0000
Message-ID: <170003.c1116953963@nixpkgs.nixlore.dev>
In-Reply-To: <170003@nixpkgs.nixlore.dev>
References: <170003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170003#issuecomment-1116953963
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably not a right place for this question so my apologies in advance.

In the past one could update mesa drivers without full system rebuild using `driDrivers` attribute like this
https://github.com/NixOS/nixpkgs/issues/165636#issuecomment-1079649286

PR https://github.com/NixOS/nixpkgs/pull/161085 removed this attribute and this approach no longer works. Is there some way to achieve similar result? Or this is something that was never supported/recommended in the first place and was a hack?
