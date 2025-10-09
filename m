From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 09 Oct 2025 03:36:28 +0000
Message-ID: <230623.c3383974572@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3383974572
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gone through and cleaned up functions, moved module options to RFC 42 style settings, fixed XML generation to support arbitrary settings, among other things. I'm at the point where I need to start testing deploying the agent, and need to have a server to go with.

Would those excited for this prefer the agent come first, with a separate PR for the server components (indexer, dashboard, etc), or that all components arrive at the same time with a potentially longer wait?

Additionally, is there someone with a server/dashboard/indexer etc installation who would be willing to provide information on how the components install on a typical system? Ideally a bare metal install, rather than a dockerized one. I *can* gather said information myself if needed, it would just mean less wading through source code and the like.
