From: "astro" <astro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svd2rust: 0.14.0 -> 0.17.0
Date: Fri, 30 Apr 2021 17:12:36 +0000
Message-ID: <121102.c830237904@nixpkgs.nixlore.dev>
In-Reply-To: <121102@nixpkgs.nixlore.dev>
References: <121102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121102#issuecomment-830237904
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd argue that this tool isn't much used as a dependency of other packages. Instead, you use it once to generate a new PAC crate for an MCU. People upload these to crates.io then where they can be used without running svd2rust again.
