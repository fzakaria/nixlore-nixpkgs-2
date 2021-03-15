From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build input propagation
Date: Mon, 15 Mar 2021 21:14:07 +0000
Message-ID: <116317.c799756580@nixpkgs.nixlore.dev>
In-Reply-To: <116317@nixpkgs.nixlore.dev>
References: <116317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116317#issuecomment-799756580
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The final list should be `[abseil-cpp c-ares re2 zlib]`.

I think we can leave out abseil-cpp for now i.e. `[c-ares re2 zlib]`, because we still build with the bundled abseil
