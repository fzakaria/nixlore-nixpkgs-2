From: "ktemkin" <ktemkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The sources of `nmigen` packages are a fork of the original nmigen by m-labs
Date: Fri, 01 Oct 2021 18:02:22 +0000
Message-ID: <140015.c932443372@nixpkgs.nixlore.dev>
In-Reply-To: <140015@nixpkgs.nixlore.dev>
References: <140015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140015#issuecomment-932443372
X-GitHub-Login: ktemkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I've looked into this quite a bit when I started a significant project based on nMigen, and I'm happy to provide some insight. (Note that while I've read the relevant agreements between whitequark and M-Labs, I am not a lawyer.)

At the point where nMigen was created, whitequark was not a formal employee of M-Labs; but instead was receiving a small amount of sponsorship for its development via them. As nMigen was intended to be a successor to M-Labs' original Migen, whitequark opted to initially create the repo under the M-labs organization, but given wq **was not a paid employee and was under no contractual agreement**, she remains the author of all nmigen code, including for purposes of copyright. 

I don't see how her moving her preferred git repository **for code she is the correct IP holder for** constitutes a fork. The fact that M-Labs later tried to claim the project as their own doesn't change that the whitequark has been its primary author since the very beginning, nor does that claim give them any legal ownership or authority over the project.

It seems to me like there's a simple choice, here: an uninformed user installing `nmigen` can either get the most up-to-date code from its original author and IP holder, or they can get a stale codebase that hasn't been maintained, but which matches the original location of the nmigen project. I'd think the choice is obvious.
