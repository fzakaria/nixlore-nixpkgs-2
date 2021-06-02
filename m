From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add terminfo output to foot
Date: Wed, 02 Jun 2021 15:30:06 +0000
Message-ID: <125390.c853126236@nixpkgs.nixlore.dev>
In-Reply-To: <125390@nixpkgs.nixlore.dev>
References: <125390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125390#issuecomment-853126236
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is a very good idea! Unfortunately it doesn't seem to be possible to specify a *separate* install directory for foot's terminfo so far (it is installed to `datadir` along with the license etc.). I'll open an upstream ticket, they are usually very helpful, and then we'll be hopefully be able to set this pretty soon.
