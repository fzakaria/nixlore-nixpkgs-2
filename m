From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duply: fix ftp usage
Date: Fri, 04 Nov 2022 14:09:23 +0000
Message-ID: <199525.c1303613141@nixpkgs.nixlore.dev>
In-Reply-To: <199525@nixpkgs.nixlore.dev>
References: <199525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199525#issuecomment-1303613141
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> for ftp, duply depends on ltfp on PATH, which is not possible if the wrapper resets PATH.

Alternatively, add lftp to the wrapper?

I'm not using duply anymore, so not sure if we should provide all runtime deps by default or not. (I generally prefer making things work out-of-the-box though, even if it makes closure sizes bigger.)
