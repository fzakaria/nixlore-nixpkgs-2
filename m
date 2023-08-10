From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redpanda: 23.1.13 -> 23.2.11
Date: Thu, 10 Aug 2023 03:01:32 +0000
Message-ID: <248256.c1672480109@nixpkgs.nixlore.dev>
In-Reply-To: <248256@nixpkgs.nixlore.dev>
References: <248256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248256#issuecomment-1672480109
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raja updating redpanda is not just a simple hash update. The tooling needs to be updated carefully.
This is the last PR that was done correctly and had a working version
https://github.com/NixOS/nixpkgs/pull/216758
Basically each toolchain needs to be tailored specifically to what is used upstream in the repo.
Let me know if anything doesn't make sense.
