From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nb: init at 5.7.8
Date: Fri, 13 May 2022 09:14:37 +0000
Message-ID: <110962.c1125831389@nixpkgs.nixlore.dev>
In-Reply-To: <110962@nixpkgs.nixlore.dev>
References: <110962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110962#issuecomment-1125831389
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, unfortunate that this was merged. I had picked this back up, figured there was no rush since it's been so long anyway. The current state of the package means it's pretty much unusable.

It's a very annoying script to package because it's supposed to pick things up from the `PATH` but in my testing that didn't work properly. It doesn't manage to pick up `VISUAL` nor `EDITOR` for example so I couldn't add notes. Simply wrapping it isn't straightforward because what editor should we wrap it with? Wrapping also messes up all the help messages because `nb` tries to be smart about it and use the name it was executed with everywhere, hence getting `.nb-wrapped` everywhere in the help and that command isn't actually on the `PATH` so it all becomes a bit confusing.
