From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow 'pipe' and 'pipe2' SystemCallFilters
Date: Wed, 19 May 2021 09:52:43 +0000
Message-ID: <123649.c843941451@nixpkgs.nixlore.dev>
In-Reply-To: <123649@nixpkgs.nixlore.dev>
References: <123649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123649#issuecomment-843941451
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> https://github.com/nginx/nginx/blob/master/src/os/unix/ngx_posix_init.c#L124

That ist dead code, see L117

> https://github.com/nginx/nginx/blob/master/src/event/ngx_event_pipe.c#L119

That is just a String, i dont see a Pipe syscall.
