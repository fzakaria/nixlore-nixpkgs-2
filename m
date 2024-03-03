From: "JonathanBrouwer" <JonathanBrouwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate doesn't ask for privileged escalation when editing a file owned by root
Date: Sun, 03 Mar 2024 14:59:16 +0000
Message-ID: <176409.c1975189424@nixpkgs.nixlore.dev>
In-Reply-To: <176409@nixpkgs.nixlore.dev>
References: <176409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176409#issuecomment-1975189424
X-GitHub-Login: JonathanBrouwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I figured out the problem, I had to add `kdePackages.ktexteditor` to my list of system packages. I feel like this should've been enabled by default
