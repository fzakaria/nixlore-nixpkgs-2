From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/docker: pass tlsVerify to support http registries
Date: Fri, 13 Aug 2021 10:01:17 +0000
Message-ID: <125211.c898343037@nixpkgs.nixlore.dev>
In-Reply-To: <125211@nixpkgs.nixlore.dev>
References: <125211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125211#issuecomment-898343037
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To prevent this, we need something like https://github.com/NixOS/nixpkgs/issues/133739 and use it to define `skopeo.passthru.tests.dockerTools-pullImage`
