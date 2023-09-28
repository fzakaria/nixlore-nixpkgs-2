From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Thu, 28 Sep 2023 15:07:40 +0000
Message-ID: <255998.c1739480392@nixpkgs.nixlore.dev>
In-Reply-To: <255998@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#issuecomment-1739480392
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we need to make major changes for that, I think it would be better to proceed with 2.13.0 as is.

Maybe it's worth to try to build 2.14.0.
Indeed, currently, 2.13.0 doesn't build with cuda support. Instead of fixing it twice, we might directly target 2.14.0.
