From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Tue, 26 Aug 2025 08:26:45 +0000
Message-ID: <208951.c3223142558@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3223142558
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love to spend some time working out specifically what the relevant difference is between `gitFull` and `git` – my guess is there's some specific library that gets pulled in for `gitFull` that is causing problems, and might therefore cause problems for anything else that uses the same library.

So if anyone fancies buying me a Mac to do some digging…
