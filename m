From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: execute a single lego command
Date: Fri, 19 Jun 2020 19:13:35 +0000
Message-ID: <91042.r434292278@nixpkgs.nixlore.dev>
In-Reply-To: <91042@nixpkgs.nixlore.dev>
References: <91042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91042#pullrequestreview-434292278
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hi datafoo! This is a nice solution, using openssl makes sense and probably doesn't hurt to make it a dependency. It's inevitable that it would be needed on a system using the acme module in the first place.

As for whether lego was the only choice, and why I chose it. Initially, my PR was based on another PR that used lego and that had received sufficient reviews and discussion to justify the selection of lego, and I certainly wasn't familiar enough with any other client to convince people otherwise. I simply continued the implementation and got it merged, having had it in production for a couple months beforehand.

However, I have been working on an update to the acme module as a whole.. I've been delayed just by being busy at work, but it does address this issue along with many, many others. I'll open a WIP PR now, which I should've done ages ago, and you can decide if you want to merge this PR regardless. If I don't get my work finished, this should definitely be added.

Reviewed-by: m1cr0man <m1cr0man@users.noreply.github.com>
