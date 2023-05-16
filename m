From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Tue, 16 May 2023 18:16:58 +0000
Message-ID: <226346.c1550147579@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1550147579
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kylechui, the bug is fixed. Update unstable packages to the latest ones. Can you confirm that everything is working properly? And if it works, you can close this issue.

I tried adding features to enable the "Disable while typing" feature but it didn't work :disappointed: I've looked through the keyd issue/discussion and commit history a few times, it looks like it won't be easy to do. The author himself recently removed the quirks from repo, because many cornerstones derive from this.
