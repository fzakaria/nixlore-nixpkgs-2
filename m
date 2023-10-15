From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Sun, 15 Oct 2023 00:50:34 +0000
Message-ID: <251687.c1763222490@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1763222490
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, I had mostly forgotten about this and have been keeping myself busy otherwise so might not have time to finish shortly...

Regarding my last comment, I was waiting for feedback from upstream regarding the default config but they're really really bad at replying to github so never got any answer; they reverted the "simpler nginx config" shortly after committing it and now there's both configs in their documentation.
Basically, we get to pick between either proxying everything through node, or keeping the complex config that does the bulk of simple files sending through nginx. I guess we should strive to keep the efficient config if we can, but if the simple config works it could work as a first step.

With that in mind, what do you think @RaitoBezarius ?
I don't think there's any hurry so while I might not have much time right now, I'll be happy to work with you to convert the horrible nginx config text block as something more dynamic, but I could use some pointers to start with (see previous questions) when you have time to answer.
If you don't have time either (let's say until the end of the year), let's just make this simple and proxy it all for now and I'll open a follow-up PR later™

Cheers.
