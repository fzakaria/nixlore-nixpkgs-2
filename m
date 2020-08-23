From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwebengine: fix build for darwin
Date: Sun, 23 Aug 2020 05:19:01 +0000
Message-ID: <95826.c678730934@nixpkgs.nixlore.dev>
In-Reply-To: <95826@nixpkgs.nixlore.dev>
References: <95826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95826#issuecomment-678730934
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could not resolve SDK product version for 'macosx'.

I suspect, this might be a consequence of not overwriting find_sdk.py and sdk_info.py.
