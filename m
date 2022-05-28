From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dyff: 1.5.2 -> 1.5.3
Date: Sat, 28 May 2022 09:42:58 +0000
Message-ID: <174896.c1140223064@nixpkgs.nixlore.dev>
In-Reply-To: <174896@nixpkgs.nixlore.dev>
References: <174896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174896#issuecomment-1140223064
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changes look okay:

- https://github.com/homeport/dyff/commit/2e6f1c072605bfdcc007294bb026539e486e1a7a Omit empty documents in Kubernetes compare
- https://github.com/homeport/dyff/commit/37b5613f311a24c524627478bbdf047e52d11bd4 Add implicit managedFields exclude
- https://github.com/homeport/dyff/commit/16e0fd6c02dc2a6f2de8dc0d0c3c253bf8d9730a Fix regression when using Dot style paths
- https://github.com/homeport/dyff/commit/4cf6fb5e73d5f4b4acd2c520ccd6a387b071944b Add exclude option and support filter option
- https://github.com/homeport/dyff/commit/416d58b8e8ce6f9f208a662c4b3a6e2a9bb142ee Fixes downloader to get fetch non-empty release
