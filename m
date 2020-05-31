From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cachix tests fail - report too old Nix
Date: Sun, 31 May 2020 19:06:55 +0000
Message-ID: <89255.c636514297@nixpkgs.nixlore.dev>
In-Reply-To: <89255@nixpkgs.nixlore.dev>
References: <89255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89255#issuecomment-636514297
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A slight clarification:

This appears to just be a test at parsing various Nix versions, not that Nix `2.0.1pre6053_444b921` is installed on whatever machine ran the build/test. This was discussed on @peti's livestream last Friday, where he filed this issue: https://github.com/cachix/cachix/issues/308.

(Here's the part of the stream where it occurred: https://www.twitch.tv/videos/635552787?t=00h28m33s.)
