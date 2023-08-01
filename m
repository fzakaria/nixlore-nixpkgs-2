From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 09:36:08 +0000
Message-ID: <245509.r1556549549@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#pullrequestreview-1556549549
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for doing this, it looks great!

- Can you add the meta to the bootstrap packages as well?
- Is it possible to keep `bootstrapped-pip` and its hook around? I would not be surprised if somebody is using this directly. It would have to be deprecated.
- Have you tested with cross? I wonder whether that functions (with the nested bootstrap attribute set)
