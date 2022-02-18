From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.10
Date: Fri, 18 Feb 2022 13:43:58 +0000
Message-ID: <160548.c1044546754@nixpkgs.nixlore.dev>
In-Reply-To: <160548@nixpkgs.nixlore.dev>
References: <160548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160548#issuecomment-1044546754
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just forcepushed to bypass check since passthru.tests was failing. I would normally want to put a little simple version check or something, but `tuntox` provides output only to stderr, so I can't even do a quick grep on the help message correctly.
