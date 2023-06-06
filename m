From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] abseil-cpp_202301: init at 20230125.3
Date: Tue, 06 Jun 2023 17:14:32 +0000
Message-ID: <231286.c1579157503@nixpkgs.nixlore.dev>
In-Reply-To: <231286@nixpkgs.nixlore.dev>
References: <231286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231286#issuecomment-1579157503
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tracked all usages of the default version and pinned them back to avoid the huge rebuild.

Should we create an issue to unpin them, or should we continue in this PR?
I'll check if some of the pins are easy to remove, but I had quite a lot of issues that seemed unrelated to the change. For example redpanda fails on
> Could NOT find LibXml2 (missing: LIBXML2_LIBRARY LIBXML2_INCLUDE_DIR)

which doesn't really seem related
