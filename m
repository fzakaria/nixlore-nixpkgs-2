From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added epub2txt2
Date: Tue, 23 May 2023 02:08:47 +0000
Message-ID: <233342.r1438127453@nixpkgs.nixlore.dev>
In-Reply-To: <233342@nixpkgs.nixlore.dev>
References: <233342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233342#pullrequestreview-1438127453
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more nitpicks:
The first commit should be `maintainers: add leonid`, not `add leonid`
And the build is failing on darwin due to the incorrect use of gcc on darwin, you may fix it by setting `makeFlags = [ "CC:=$(CC)" ];`
