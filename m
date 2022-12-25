From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.24.3 -> 3.25.1
Date: Sun, 25 Dec 2022 09:40:33 +0000
Message-ID: <206799.c1364653253@nixpkgs.nixlore.dev>
In-Reply-To: <206799@nixpkgs.nixlore.dev>
References: <206799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206799#issuecomment-1364653253
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin x86 and arm64 use different toolchains, so they may differ. But in general I'd say that 3 working platforms gives good confidence. Some reverse deps should be built before merging to build some confidence though.

@ofborg build rapidjson
