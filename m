From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rmlint: darwin.support
Date: Tue, 06 Apr 2021 08:28:36 +0000
Message-ID: <118461.c813934770@nixpkgs.nixlore.dev>
In-Reply-To: <118461@nixpkgs.nixlore.dev>
References: <118461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118461#issuecomment-813934770
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > There is some impurity going on. Only difference between builds was adding a `--build-args="--fallback"`
> 
> Can you be a bit more precise as it is unclear for me what you mean?

I built this twice using nixpkgs-review on a MacBookPro, but with different settings. The first failed. The second with “fallback” succeeded. I don’t fully know why this happened, but my mental model of the situation is that the Darwin build should have either succeeded or not. Though this could have been just a transient issue.
