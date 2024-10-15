From: "soopyc" <soopyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writefreely: Fix admin user generation and federation
Date: Tue, 15 Oct 2024 07:46:48 +0000
Message-ID: <232416.c2413138998@nixpkgs.nixlore.dev>
In-Reply-To: <232416@nixpkgs.nixlore.dev>
References: <232416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232416#issuecomment-2413138998
X-GitHub-Login: soopyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks fine to me, but (correct me if i'm wrong) i think using `makeWrapper` to wrap openssl with the executable would be a better solution.
