From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_4: add readline support
Date: Thu, 31 Dec 2020 09:54:37 +0000
Message-ID: <107885.r560310805@nixpkgs.nixlore.dev>
In-Reply-To: <107885@nixpkgs.nixlore.dev>
References: <107885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107885#pullrequestreview-560310805
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it'd be good to build lua with readline support.

Rather than adding the define 'manually', I wonder if it'd be possible to specify `linux-readline` as the target platform for 5.4?
