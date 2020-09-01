From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubernetes: 1.18.8 -> 1.19.1
Date: Tue, 01 Sep 2020 13:15:49 +0000
Message-ID: <96446.c684844893@nixpkgs.nixlore.dev>
In-Reply-To: <96446@nixpkgs.nixlore.dev>
References: <96446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96446#issuecomment-684844893
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I'm not sure any more if we need a release note for that change.

I guess it's a matter of taste. I don't know what the official policy is in the community.

I _do_ know that some use Kubernetes without easyCerts enabled ( my company included ) and we will be affected by the Golang 1.15 upgrade. Hmm, I don't know. It's more like a Go 1.15 release note I guess.

@srhb any opinions?

Other than that. This PR looks good to merge for me. :)
