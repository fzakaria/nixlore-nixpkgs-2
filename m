From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duply: fix ftp usage
Date: Fri, 04 Nov 2022 14:12:13 +0000
Message-ID: <199525.c1303616760@nixpkgs.nixlore.dev>
In-Reply-To: <199525@nixpkgs.nixlore.dev>
References: <199525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199525#issuecomment-1303616760
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it's `duplicity` that needs `lftp`, not `duply` (a frontend). Perhaps we'll just add `lftp` there instead?
