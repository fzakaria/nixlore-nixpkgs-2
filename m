From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs stack uses different hpack than upstream binary release
Date: Thu, 06 Apr 2023 11:37:21 +0000
Message-ID: <223390.c1498926511@nixpkgs.nixlore.dev>
In-Reply-To: <223390@nixpkgs.nixlore.dev>
References: <223390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223390#issuecomment-1498926511
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If someone's team uses “stack-2.9.3: hpack-0.35.1” but they themselves get our “stack-2.9.1: hpack-0.35.0” do they still have this problem?

My understanding is that this is correct.  If you're using `stack` + `hpack` in a team setting, you have to make sure everyone uses the same version of `stack`, compiled with the same version of `hpack`.  (Although it might be the case that you only have to make sure the `hpack` version is the same, you don't all necessarily have to use the same version of `stack`.)
