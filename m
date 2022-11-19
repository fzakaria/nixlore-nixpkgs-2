From: "coreyberla" <coreyberla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus navigates folders very slowly and ignores theming
Date: Sat, 19 Nov 2022 22:44:45 +0000
Message-ID: <197188.c1320985496@nixpkgs.nixlore.dev>
In-Reply-To: <197188@nixpkgs.nixlore.dev>
References: <197188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197188#issuecomment-1320985496
X-GitHub-Login: coreyberla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That branch should bring the List View / Grid View performance roughly in line.  In 43.0 we are creating tons of unnecessary objects for the invisible columns in List View. 

5 seconds is still slower than I'd expect.  For me launching nautilus (completely fresh) takes 1 second.  I'm opening straight into a large folder of 500 items.

You can use `nautilus -q` to quit any existing sessions (instead of killing the process)
