From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Mon, 14 Mar 2022 20:17:40 +0000
Message-ID: <160960.c1067246548@nixpkgs.nixlore.dev>
In-Reply-To: <160960@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#issuecomment-1067246548
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Forkk what's the point of this when polymc is already packaged

MultiMC and PolyMC are different projects with different goals. From what I can tell, PolyMC has plans to diverge from upstream MultiMC. This is like asking what the point of packaging vim is when neovim is already packaged.


> > and we are required by microsoft to keep the MSA ID needed for authentication as hidden as is practical
> 
> Microsoft's ToS explicitly differentiates between an `Application ID` and `Access Credentials`. The only thing that needs to be kept secret are those `Access Credentials`. In fact, to verify the use of a domain (domain as in DNS) in an Azure Active Directory application, you need to place said `Application ID` at a predictable (`.well-known`) directory on a web server. [[1](https://docs.microsoft.com/en-us/legal/microsoft-identity-platform/terms-of-use#3-application-registration)]

I'm not really interested in turning this into some argument over the MSA ID situation, and any such argument here would be unproductive anyway, as I don't contribute to MultiMC anymore aside from helping people in discord, and have basically no real decision making ability. I am here so I have something to point NixOS users at in our support channels. I don't care how that problem is solved, just that it is solved in a way we can support upstream.

I would appreciate if someone with commit access could weigh in on this, so I know whether it's worth investing more time into this PR, or if I should just turn it into a flake.
