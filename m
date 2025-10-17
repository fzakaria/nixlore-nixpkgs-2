From: "yeldiRium" <yeldiRium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] writeArgbashShellApplication
Date: Fri, 17 Oct 2025 14:32:58 +0000
Message-ID: <223144.c3415854714@nixpkgs.nixlore.dev>
In-Reply-To: <223144@nixpkgs.nixlore.dev>
References: <223144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223144#issuecomment-3415854714
X-GitHub-Login: yeldiRium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ldub i like the idea here but have a question on usage:

If you build scripts with this wrapper, the file's source code won't include the argbash generated code.
This is great on one hand, since it makes the source files less cluttered and easier to read and edit.
On the other hand it means that there are variable declarations missing that are used in the scripts and static analysis is impaired.

Do you have some editor integration for this, am I missing something or do you just not care about that while writing scripts?
