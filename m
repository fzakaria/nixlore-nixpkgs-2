From: "urlordjames" <urlordjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drogon: 1.8.2 -> 1.8.3
Date: Wed, 25 Jan 2023 23:07:49 +0000
Message-ID: <212206.c1404340619@nixpkgs.nixlore.dev>
In-Reply-To: <212206@nixpkgs.nixlore.dev>
References: <212206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212206#issuecomment-1404340619
X-GitHub-Login: urlordjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rented an ARM EC2 instance for testing and it seemed to build fine for me.  I thought it was some kind of race condition given the failing test was related to time, so I tried again using a bigger instance  (48 vCPUs) to increase the likelihood I would encounter it.  Even with the bigger instance and repeating the build many times, I can't seem to reproduce the failing build on OfBorg.  It looks like it might be a rare race condition?  I think I'll just patch out that test in my next commit and open an issue upstream.  As for the darwin issue, I'll rent an EC2 instance and try to track it down tomorrow when I get the chance.
