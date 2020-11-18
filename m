From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kube3d: increase discoverability
Date: Wed, 18 Nov 2020 15:07:39 +0000
Message-ID: <99563.c729740761@nixpkgs.nixlore.dev>
In-Reply-To: <99563@nixpkgs.nixlore.dev>
References: <99563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99563#issuecomment-729740761
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac thanks for the PR, I like your changes, but I have 2 questions:
- Why did you convert buildFlagsArray to an array?
- Why did you replaced stdenv.lib with lib?

About the first question, I found this related issue: https://github.com/NixOS/nixpkgs/issues/99200 but I still don't understand the reason. 

I'm not opposed to do that changes, I just want to understand the motivation behind them
