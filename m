From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spirv-tools: 2020.2 -> 2021.3
Date: Sun, 31 Oct 2021 16:20:18 +0000
Message-ID: <143786.c955743983@nixpkgs.nixlore.dev>
In-Reply-To: <143786@nixpkgs.nixlore.dev>
References: <143786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143786#issuecomment-955743983
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Can't say I'm too happy about spirv-tools' way of depending on a very specific commit (it doesn't build with the latest commit of spirv-headers anymore). But I guess the closest alternative would be just vendoring the headers in. Which I guess is what most dependents actually do. Maybe it would make sense to eventually do something similar here as well.
