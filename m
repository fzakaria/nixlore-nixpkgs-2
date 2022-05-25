From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logrotate: 3.19.0 -> 3.20.1
Date: Wed, 25 May 2022 18:42:26 +0000
Message-ID: <174565.c1137706415@nixpkgs.nixlore.dev>
In-Reply-To: <174565@nixpkgs.nixlore.dev>
References: <174565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174565#issuecomment-1137706415
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to apply the two commits on top of logrotate version 3.18.1, as present in the release-21.11 branch. However, not even the `logrotate.c` file can be patched, as there were to many changes in between. As I don't want to introduce further issues, I don't want to create a patch by myself. Thus, could we just backport this PR?

__Edit:__ Those are the commits in question:
- https://github.com/logrotate/logrotate/commit/1f76a381e2caa0603ae3dbc51ed0f1aa0d6658b9
- https://github.com/logrotate/logrotate/commit/addbd293242b0b78aa54f054e6c1d249451f137d

They were also mentioned at the oss-security list, <https://www.openwall.com/lists/oss-security/2022/05/25/5>.
