From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsd: unbreak the build for guiSupport=false
Date: Wed, 27 Jul 2022 19:05:10 +0000
Message-ID: <182173.c1197250749@nixpkgs.nixlore.dev>
In-Reply-To: <182173@nixpkgs.nixlore.dev>
References: <182173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182173#issuecomment-1197250749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I understand that the file is never there? (assuming `guiSupport == false`)

I believe that is correct.

> Why not delete that line then?

An abundance of caution.  But you're right, leaving dead code there is worse.  I've removed it in the latest commit.
