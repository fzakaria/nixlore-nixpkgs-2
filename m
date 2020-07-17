From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us: meeting recordings have no sound
Date: Fri, 17 Jul 2020 16:52:31 +0000
Message-ID: <93341.c660220402@nixpkgs.nixlore.dev>
In-Reply-To: <93341@nixpkgs.nixlore.dev>
References: <93341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93341#issuecomment-660220402
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because it's not free software I see no way at all I can help debug this.

I don’t know how either. :'(

> Did it work for you on a different distro?

Yes, exactly. Also I suppose that zoom.us have rather extensive tests in place, and wouldn’t release a version with such a bug.

Perhaps, as the first step, we could look at its `strace` when “Record” is being pressed — maybe it’s missing some library?
