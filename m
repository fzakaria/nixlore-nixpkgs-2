From: "rytec-nl" <rytec-nl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: Added nomachine server and rename to nomachine
Date: Wed, 16 Mar 2022 16:03:04 +0000
Message-ID: <153072.c1069296594@nixpkgs.nixlore.dev>
In-Reply-To: <153072@nixpkgs.nixlore.dev>
References: <153072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153072#issuecomment-1069296594
X-GitHub-Login: rytec-nl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@talyz Ah yes, it could be like I said that it was a leftover from attempts to get it all working. However it could be that internally `/etc/NX/nxserver` is called in a way that requires the wrapper. But since it all seems to be working now I don't think that is the case, just something to be mindful off. 

What should be next steps for this pull request? Is it necessary to work on the loose ends (audio config, Wayland and perhaps other things), or would working towards a first merge with this  basic working version be more desirable.
