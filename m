From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 04 Dec 2023 20:21:14 +0000
Message-ID: <256324.c1839412354@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1839412354
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NOTE: I'm unable to move the code gating saxpy into a separate PR because its presence depends on final.cudaVersion and causes an infinite recursion error :(

It should work just fine on `master` I'm almost sure. I think the infinite recursion limitations have something to do with the present PR but I currently struggle to say more
