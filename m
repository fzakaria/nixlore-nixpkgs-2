From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multimc: hardcode jdk paths and use latest jdk by default
Date: Tue, 22 Jun 2021 18:22:34 +0000
Message-ID: <127456.c866226376@nixpkgs.nixlore.dev>
In-Reply-To: <127456@nixpkgs.nixlore.dev>
References: <127456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127456#issuecomment-866226376
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@musfay I just checked it out and the sorting of java versions doesn't seem quite right. MultiMC picks up the `java` executable I have installed globally in the list of JVMs and selects that by default instead of the highest java version number.

https://user-images.githubusercontent.com/1858154/122979160-39cfa800-d365-11eb-8f88-be71f5bf2f74.png

I took a look at the changes and it looks like the patch to fix the version sorting was removed when you force-pushed.
