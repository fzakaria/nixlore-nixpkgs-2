From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 21 Apr 2024 22:09:03 +0000
Message-ID: <224881.c2068218297@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#issuecomment-2068218297
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did start looking at this, but didn't get terribly far yet.

A resholve bump that had been in staging the past few weeks landed in master/unstable this weekend, and a fix I made there for better cross support broke compatibility with one `sed` invocation in the main pihole script.

I have that fixed and opened a bump PR (linked above, again through staging). I have pihole building on top of that bump already, so I should be able to get back to reviewing now.
