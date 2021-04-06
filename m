From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] appimagekit: 2018-07-27 -> 2020-12-31
Date: Tue, 06 Apr 2021 00:15:19 +0000
Message-ID: <116501.c813734735@nixpkgs.nixlore.dev>
In-Reply-To: <116501@nixpkgs.nixlore.dev>
References: <116501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116501#issuecomment-813734735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I'm not sure I did the right thing adding `unset SOURCE_DATE_EPOCH` to the wrapper script. I don't really understand what that does, but `mkquashfs` was complaining about it being set, and this got it to shut up.

It contains a timestamp to make the build reproducible. We set it to 1.1.1980 IIRC.
