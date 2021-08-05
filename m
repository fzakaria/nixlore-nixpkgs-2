From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /etc/zinputrc points to non-existant store path
Date: Thu, 05 Aug 2021 14:50:15 +0000
Message-ID: <132732.c893521752@nixpkgs.nixlore.dev>
In-Reply-To: <132732@nixpkgs.nixlore.dev>
References: <132732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132732#issuecomment-893521752
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is pointing to the file directly instead of into a nixpkgs checkout in my 21.05 system:

AFAICS this commit was not backported to 21.05. Reverting eb7120dc79966d5ed168321fd213de38de13a2b1 fixed my issue.
