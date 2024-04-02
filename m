From: "NateWright" <NateWright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: Empty Files on chunked uploads
Date: Tue, 02 Apr 2024 19:15:39 +0000
Message-ID: <252980.c2032884695@nixpkgs.nixlore.dev>
In-Reply-To: <252980@nixpkgs.nixlore.dev>
References: <252980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252980#issuecomment-2032884695
X-GitHub-Login: NateWright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am going to try `fastcgi_request_buffering = on` and then try `chunked_transfer_encoding on;` if it does not work.
