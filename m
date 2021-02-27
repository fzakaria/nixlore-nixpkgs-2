From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poke: init at 1.0
Date: Sat, 27 Feb 2021 15:34:46 +0000
Message-ID: <114523.c787090854@nixpkgs.nixlore.dev>
In-Reply-To: <114523@nixpkgs.nixlore.dev>
References: <114523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114523#issuecomment-787090854
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mindavi Oh, thanks! I'll add that. It's only needed for the `buildInputs` since tests are disabled by default in a cross build, but it's probably clearer to do it for both.
