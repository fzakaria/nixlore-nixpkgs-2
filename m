From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dotnet license
Date: Sun, 28 Jan 2024 15:10:12 +0000
Message-ID: <169427.c1913628226@nixpkgs.nixlore.dev>
In-Reply-To: <169427@nixpkgs.nixlore.dev>
References: <169427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169427#issuecomment-1913628226
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found this thread.  I've been working on the source build mentioned above (#190129).

In order to build it in nixpkgs, we still need to bootstrap with a binary sdk (and some other stuff from nuget).  Currently it uses the existing one packaged in nixpkgs, but I suppose we could avoid that by building our own bootstrap blobs.

Anyone have any thoughts on that?
