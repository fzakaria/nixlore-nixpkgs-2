From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] python310Packages.google-*: mass update
Date: Thu, 25 Aug 2022 07:50:32 +0000
Message-ID: <187800.c1226904254@nixpkgs.nixlore.dev>
In-Reply-To: <187800@nixpkgs.nixlore.dev>
References: <187800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187800#issuecomment-1226904254
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The biggest new failure AFAICT is python310Packages.apache-beam, which is [building fine on master](https://hydra.nixos.org/build/188038838). Here's the [full log](https://gist.github.com/samuela/9d194364ebe5a318380306eb9aac8887) of build errors from nixpkgs-review. Lots of things depend on apache-beam, so I think that's where a bunch of the other failures are originating from...
