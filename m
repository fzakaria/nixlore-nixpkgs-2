From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icoutils: fix build on aarch64-darwin
Date: Thu, 24 Feb 2022 12:59:57 +0000
Message-ID: <161620.c1049834631@nixpkgs.nixlore.dev>
In-Reply-To: <161620@nixpkgs.nixlore.dev>
References: <161620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161620#issuecomment-1049834631
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> * snapdragon-profiler

This failed to build because it is non-free, and I did not have `snapdragonprofiler_external_linux.tar.gz` in the store. I’m not a registered Qualcomm developer, and I’m not going to sign up to be one, so that will just have to be a failure in this `nixpkgs-review` run.
