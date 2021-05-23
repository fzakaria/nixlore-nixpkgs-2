From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: disable more logging
Date: Sun, 23 May 2021 04:52:21 +0000
Message-ID: <123979.c846501770@nixpkgs.nixlore.dev>
In-Reply-To: <123979@nixpkgs.nixlore.dev>
References: <123979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123979#issuecomment-846501770
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a specific reason you want to do this? I assume upstream enables it by default to make debugging easier and if you encounter issues, you would need to recompile NM without this flag to debug.

As far as i can see this should have no immediate effect on normal systems, since debug level `TRACE` is required to receive the messages from `more_logging`. Let's keep it as is.
