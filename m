From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE chromium based systems cannot attach files after sleep - report empty files everywhere
Date: Wed, 20 Jul 2022 21:12:19 +0000
Message-ID: <164685.c1190762527@nixpkgs.nixlore.dev>
In-Reply-To: <164685@nixpkgs.nixlore.dev>
References: <164685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164685#issuecomment-1190762527
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a hot hint [over here](https://ask.fedoraproject.org/t/cant-attach-upload-files-in-google-chrome-recently-updated-to-f31/4030/25) and it seems to have to do with the filename and not the sleep as probably imagined by myself.

If the path to the file contains special characters like in my case `ä` it becomes 0 files size. If the path does not contain such characters, it just works.
