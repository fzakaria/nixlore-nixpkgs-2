From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix `/etc/resolv.conf` reference in FHS env
Date: Tue, 09 Nov 2021 23:48:34 +0000
Message-ID: <145258.c964647199@nixpkgs.nixlore.dev>
In-Reply-To: <145258@nixpkgs.nixlore.dev>
References: <145258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145258#issuecomment-964647199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means the content of the file is no longer life updated, right?

This is a problem because when you switch networks search and nameserver gets updated usually. Ideally We should follow the symlink. What happens if we ro-bind the target of the symlink? Does that work?
