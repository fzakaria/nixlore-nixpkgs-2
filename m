From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: remove setting of CMAKE_CXX_STANDARD flag
Date: Mon, 07 Jun 2021 23:42:12 +0000
Message-ID: <126105.c856331462@nixpkgs.nixlore.dev>
In-Reply-To: <126105@nixpkgs.nixlore.dev>
References: <126105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126105#issuecomment-856331462
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like your best bet is to override abseil the cmakeFlags in your own project, but it’d be nice if I had a better solution to recommend. Sorry.
