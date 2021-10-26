From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Tue, 26 Oct 2021 10:07:42 +0000
Message-ID: <142282.c951784609@nixpkgs.nixlore.dev>
In-Reply-To: <142282@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#issuecomment-951784609
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented changes in a separate commit, but it's just for people involved in the PR to track changes more easily.
I'll squash all the commits when this is ready to merge.

I've moved the systemd chapter under nixos/doc/manual/development and put the systemd chapter right after the module chapter.

I've only populated 2 chapters and a half. The style is a little clumsy, I've tried to add the content I want to describe. Feel free to suggest better sentences, or just signal if you feel a section deserves more attention.

I tried to add examples to each section, but all the example basically refer to the one module that I wrote. I'm sure there are better examples, feel free to suggest any if a better modules comes to mind.

I've left the original section on systemd in the manual and added a little it. Basically the original section was describing how to do service management, so on the point of view of the cli. I added the `logs` section. I'm hoping that this section is more about `systemd services options and how to use them`.
