From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord was updated and no longer works (again)
Date: Thu, 06 Aug 2020 19:45:51 +0000
Message-ID: <94806.c670156924@nixpkgs.nixlore.dev>
In-Reply-To: <94806@nixpkgs.nixlore.dev>
References: <94806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94806#issuecomment-670156924
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if a bot did update Discord version you would still need to wait for Hydra which may be building other things at that time (Chromium builds can take a long time), and the channel won't progress until everything is built. Waiting for Hydra is very likely to be longer part of a process than updating nixpkgs.

Having a bot with commit access would also mean additional risk because if such a bot got compromised it could commit to `master` and potentially compromise NixOS installations.

And in the end, the recent update was from 0.0.10 to 0.0.11. This means that Discord update occured at most 12 times so far, and if you look into History updates that necessitate package update are getting rarer and rarer with time (Discord developers can update most things without having to update the package, and I assume what they needed package updates for they already updated to not need them anymore). This isn't necessary for Discord.

Also, Discord provides a reasonable option of opening their client in a web browser while you wait for package to be updated.
