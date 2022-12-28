From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment: fix variables type
Date: Wed, 28 Dec 2022 18:19:49 +0000
Message-ID: <208045.c1366837242@nixpkgs.nixlore.dev>
In-Reply-To: <208045@nixpkgs.nixlore.dev>
References: <208045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208045#issuecomment-1366837242
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Do you happen to know why the order of `oneOf`/`either` would matter as it does here? Seems like a bug, but I don't know enough about the internals of the module system to be able to easily track it down. (If you have no clue, I'll try to dive into it, but figured I'd ask first.)
