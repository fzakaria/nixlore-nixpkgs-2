From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma/wayland: ssh-add: Could not open a connection to your authentication agent.
Date: Thu, 07 Mar 2024 14:08:20 +0000
Message-ID: <122865.c1983581786@nixpkgs.nixlore.dev>
In-Reply-To: <122865@nixpkgs.nixlore.dev>
References: <122865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122865#issuecomment-1983581786
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'm using bash as well and it's all fine. Can you double-check that you 1. have `ssh-agent` in your PATH and 2. `SSH_AUTH_SOCK` in your environment?
