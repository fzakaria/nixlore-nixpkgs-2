From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Thu, 02 Feb 2023 09:23:36 +0000
Message-ID: <206559.c1413403745@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1413403745
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I had to replace several waits for windows with sleeps, which is unfortunate. If anybody knows a better way to get this working, that’d be great!

That's surprising. Would `wait_for_text` work instead? In general, `sleep` is not great because it invites race conditions and depends on CI load.
