From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JVM default library path includes system folders
Date: Thu, 28 Jul 2022 07:54:13 +0000
Message-ID: <103493.c1197794426@nixpkgs.nixlore.dev>
In-Reply-To: <103493@nixpkgs.nixlore.dev>
References: <103493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103493#issuecomment-1197794426
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why does openjdk 17 not have a mr?

Afaict, it has not been written yet.

> With the example above I could not reproduce the jvm crash.

You may not have the "right" libraries in `/usr` to make it crash.

> Is there a way to reproduce this issue for openjdk17?

I don't think we need a reproducer. We know that the unpatched behavior is bad, and it is highly unlikely that upstream's behavior changes, because the rest of the world depends on it.

@fzakaria did you have a specific reason not to patch OpenJDK 17? Could you patch it?
