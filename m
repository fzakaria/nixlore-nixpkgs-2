From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add rustc and cargo to the cross trunk
Date: Tue, 31 Jan 2023 13:07:16 +0000
Message-ID: <211254.c1410310994@nixpkgs.nixlore.dev>
In-Reply-To: <211254@nixpkgs.nixlore.dev>
References: <211254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211254#issuecomment-1410310994
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For future I think the "cross people" should consider some better approach for the built combinations than a single large matrix.  For example, this PR added 2*65 jobs and I wonder how big a fraction will actually be useful.  (You know, they'll all get fully rebuilt a few times each month.)
