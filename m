From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam startup fails on missing `libpipewire-0.3.so.0` library
Date: Tue, 25 May 2021 21:58:57 +0000
Message-ID: <124308.c848296198@nixpkgs.nixlore.dev>
In-Reply-To: <124308@nixpkgs.nixlore.dev>
References: <124308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124308#issuecomment-848296198
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Oro The workaround of deleting `~/.steam/steam/package/beta` works! Having a flag file is great, since it allows you to switch to stable without launching the beleaguered application.

@Artturin Thank you! I use the same tool, but I must have an out of date index. I think it's time to add reindexing to a cron job.
