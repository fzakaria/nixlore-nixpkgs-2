From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Tue, 04 Aug 2020 13:21:37 +0000
Message-ID: <94658.rc465045139@nixpkgs.nixlore.dev>
In-Reply-To: <94658.rc465041663@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev> <94658.rc465041663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#discussion_r465045139
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -0,0 +1,28 @@
> +name: "Build Packages"

Packages are taken from commit message: i.e. `hello: 1.0.0 -> 2.0.0`. This is also how ofborg works now.
