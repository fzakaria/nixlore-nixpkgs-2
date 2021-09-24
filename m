From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocm-smi: 4.3.1 -> 4.1.0
Date: Fri, 24 Sep 2021 04:40:38 +0000
Message-ID: <139278.c926336468@nixpkgs.nixlore.dev>
In-Reply-To: <139278@nixpkgs.nixlore.dev>
References: <139278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139278#issuecomment-926336468
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ryantm is this a bug? It's trying to downgrade the package.

@lovesegfault Looks correct to me. The updatescript is trying to make it be the latest release: https://github.com/RadeonOpenCompute/rocm_smi_lib/releases

If this is supposed to be an unstable package, the updatescript should get updated to reflect that.
