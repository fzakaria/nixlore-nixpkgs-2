From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshportal: init at 1.18.5
Date: Wed, 19 Jan 2022 08:24:37 +0000
Message-ID: <154324.r856444066@nixpkgs.nixlore.dev>
In-Reply-To: <154324@nixpkgs.nixlore.dev>
References: <154324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154324#pullrequestreview-856444066
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the resulting patch and built it on my system...

I can see it is downloading a bunch of go packages. Doesn't this make it unreproducible if one of the go package changes version over time?

I'm not familiar with go packaging but I think there is a way to address this.
edit: go2nix looks like it was made for this purpose
