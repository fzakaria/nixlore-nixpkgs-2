From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Mon, 24 Oct 2022 12:54:58 +0000
Message-ID: <197295.c1288991610@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288991610
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 huh.. weird. Here, using the `linuxPackages_latest` kernel, I have the pstates built as a module, just like you, but `lsmod` doesn't show it. I don't know why it won't want to be enabled, even with `amd_pstate.shared_mem=1`.
