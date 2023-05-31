From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] build-support/gradle: init
Date: Wed, 31 May 2023 01:50:06 +0000
Message-ID: <235058.c1569371555@nixpkgs.nixlore.dev>
In-Reply-To: <235058@nixpkgs.nixlore.dev>
References: <235058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235058#issuecomment-1569371555
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Input as maintainer of mindustry: This PR breaks mindustry.  Knowingly, because it sets `broken = true;`.  Please don't break mindustry.

I'm thrilled that folks are working on stuff like this.  Thank you!  Please continue.  But it's hard for me to give feedback on the details of this proposal because, as a non-gradle-expert, I just see a bunch of random changes I don't understand, some obviously-wrong changes like changing `cp` to `p`, and then the package doesn't build anymore, which makes it hard to experiment with this new thing to understand the changes being proposed.

As delroth said, please split this into separate commits.  In addition to making review feasible, this also has the benefit of making it clear that both the old way and this new way continue to work -- that this isn't some giant cut-over to a new thing that has to be done treewide in one commit (which would be bad).
