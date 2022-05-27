From: "MatthiasBenaets" <MatthiasBenaets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new-lg4ff: init at 0.3.3
Date: Fri, 27 May 2022 19:00:52 +0000
Message-ID: <174956.c1139948712@nixpkgs.nixlore.dev>
In-Reply-To: <174956@nixpkgs.nixlore.dev>
References: <174956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174956#issuecomment-1139948712
X-GitHub-Login: MatthiasBenaets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 
Thank you for the feedback. 
I'm still figuring things out since I'm very new to this.

I completely missed that there were releases available. I will update the name and rev.
Regarding `hardeningDisable`: It seems that this is not necessary for a successful build, so I will remove it in the next commit.

Is the implementation of a module necessary?
I'm posing the question because I pretty much build the derivation with the v4l2loopback package as a "reference/template", which to my knowledge also does not have a module implemented.
If it is required, where do you recommend I add it in `nixos/modules/` so I can get to work/learning?
