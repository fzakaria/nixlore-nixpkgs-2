From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: wrapper rewrite
Date: Thu, 02 Mar 2023 15:55:03 +0000
Message-ID: <219166.c1452098900@nixpkgs.nixlore.dev>
In-Reply-To: <219166@nixpkgs.nixlore.dev>
References: <219166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219166#issuecomment-1452098900
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If all the options are considered cheap, I guess I would prefer single-wrapping-in-wrapper, so that if any new need for wrapping functionality arises we can add it easily. If not, I am fine with the current option as it is already tested.
