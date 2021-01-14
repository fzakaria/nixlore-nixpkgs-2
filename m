From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: fix module by switching to eventlet worker
Date: Thu, 14 Jan 2021 17:02:22 +0000
Message-ID: <108045.c760329006@nixpkgs.nixlore.dev>
In-Reply-To: <108045@nixpkgs.nixlore.dev>
References: <108045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108045#issuecomment-760329006
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should probably update to python3 instead

zope implements a native namespace so there's not conflict in python3, but this isn't a feature in python2
