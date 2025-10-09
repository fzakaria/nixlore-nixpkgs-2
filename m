From: "sector1209" <sector1209@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 09 Oct 2025 16:08:20 +0000
Message-ID: <230623.c3386497299@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3386497299
X-GitHub-Login: sector1209
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've gone through and cleaned up functions, moved module options to RFC 42 style settings, fixed XML generation to support arbitrary settings, among other things. I'm at the point where I need to start testing deploying the agent, and need to have a server to go with.
> 
> Would those excited for this prefer the agent come first, with a separate PR for the server components (indexer, dashboard, etc), or that all components arrive at the same time with a potentially longer wait?
> 
> Additionally, is there someone with a server/dashboard/indexer etc installation who would be willing to provide information on how the components install on a typical system? Ideally a bare metal install, rather than a dockerized one. I _can_ gather said information myself if needed, it would just mean less wading through source code and the like.

Thanks for working on this :) I'm with @Xyz00777 and @andrdobr666, being able to deploy the agent repeatably to multiple hosts with a single dockerized (for now) hub is definitely preferable to the inverse.
