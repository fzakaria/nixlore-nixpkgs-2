From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsWrapper: fix mishandling of empty package list
Date: Tue, 19 Apr 2022 17:35:45 +0000
Message-ID: <169316.c1102913373@nixpkgs.nixlore.dev>
In-Reply-To: <169316@nixpkgs.nixlore.dev>
References: <169316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169316#issuecomment-1102913373
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a fix for this to exclude progs such as `emacsclient` which do not understand the `-l` switches. Please check if it is working now. This really deserves a test.
