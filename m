From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Fri, 15 Sep 2023 07:26:54 +0000
Message-ID: <252348.c1720806424@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1720806424
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can you try bisecting this?

The last time `bcachefsSimple` (but not `bcachefsEncrypted`) worked was https://github.com/koverstreet/bcachefs/commit/e48b2d1ac0a420e87e44192dcda692166019e722.
I have a strong feeling this isn't a nixpkgs issue, thus https://github.com/koverstreet/bcachefs/issues/591.
