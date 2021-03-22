From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amd-blis: 2.2 -> 3.0
Date: Mon, 22 Mar 2021 07:10:53 +0000
Message-ID: <116499.c803820105@nixpkgs.nixlore.dev>
In-Reply-To: <116499@nixpkgs.nixlore.dev>
References: <116499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116499#issuecomment-803820105
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or third option hydra does not build it at all.

Or fourth: detect in the sandbox whether the builder has a Zen CPU and only run tests if it does. I think most builders don't, but that would at least make it easy to run the tests locally.
