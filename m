From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Empty Files on chunked uploads
Date: Tue, 02 Apr 2024 19:12:19 +0000
Message-ID: <252980.c2032869926@nixpkgs.nixlore.dev>
In-Reply-To: <252980@nixpkgs.nixlore.dev>
References: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980#issuecomment-2032869926
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which option specifically?
<del>The `Transfer-Encoding: chuked` doesn't seem to be a proper solution at least.</del>

Correction (which was made after the next comment): the `fastcgi_request_buffering` thing doesn't seem to be a proper solution.
