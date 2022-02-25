From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-collector-contrib: 0.44.0 -> 0.45.0
Date: Fri, 25 Feb 2022 13:13:20 +0000
Message-ID: <160763.c1050842710@nixpkgs.nixlore.dev>
In-Reply-To: <160763@nixpkgs.nixlore.dev>
References: <160763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160763#issuecomment-1050842710
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit annoying that go errors usually don't show up within nix builds.

I got `error: 'TARGET_OS_MAC' is not defined, evaluates to 0` in my mac VM so looks like `CGO_ENABLED=0` is a hard requirement for building on mac. I've added a note so I don't remove it again :sweat_smile: 

I've made a separate PR #161832
