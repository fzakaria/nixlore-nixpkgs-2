From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot: 3.1.7 -> 3.1.8
Date: Thu, 28 Apr 2022 13:11:55 +0000
Message-ID: <170772.c1112186040@nixpkgs.nixlore.dev>
In-Reply-To: <170772@nixpkgs.nixlore.dev>
References: <170772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170772#issuecomment-1112186040
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a serious bug in the TSIG processing.  The server could crash if the TSIG was malformed.
