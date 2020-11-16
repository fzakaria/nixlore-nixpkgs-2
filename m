From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rspamd: fix builds on non-x86_64-linux platforms
Date: Mon, 16 Nov 2020 21:33:29 +0000
Message-ID: <103973.c728342125@nixpkgs.nixlore.dev>
In-Reply-To: <103973@nixpkgs.nixlore.dev>
References: <103973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103973#issuecomment-728342125
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 no, I consider that out of scope. Its not necessary for marvin's core functionality ("Making sure your PR gets a review and your reviews don't get lost.") and I don't want to have that kind of responsibility.

A merge bot has been / is discussed a lot though, for example [this](https://discourse.nixos.org/t/steam-engine-bors-for-merge-train/9676) might interest you.

@nh2 it doesn't have any support for that right now. I could imagine a simply reminder functionality at some point in the future. I have thought about some ofBorg integration anyway (it could ask the PR author to fix ofBorg errors before requesting a reviewer). Reminders are pretty far down the backlog for now though.
