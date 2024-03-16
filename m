From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: ssm-agent installed by default on Amazon Images
Date: Sat, 16 Mar 2024 07:50:04 +0000
Message-ID: <222637.c2001896597@nixpkgs.nixlore.dev>
In-Reply-To: <222637@nixpkgs.nixlore.dev>
References: <222637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222637#issuecomment-2001896597
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the agent crash? Or keep going?


 I've had it working on 23.05 to log in to machines as an alternative to ssh at work. But didn't really look at the logs 

We should see if we can convince it not to run this step.  

I don't think AWS image builder is gonna work well with nixos anyway.
