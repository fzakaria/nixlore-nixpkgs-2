From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bcachefs: 2023-06-28 -> 2023-09-12
Date: Wed, 13 Sep 2023 22:33:21 +0000
Message-ID: <252348.c1718399801@nixpkgs.nixlore.dev>
In-Reply-To: <252348@nixpkgs.nixlore.dev>
References: <252348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252348#issuecomment-1718399801
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bingo! The problem lies within there only being a single-device root.
Tested `bcachefsMulti` modified to use encryption and it works.
[installer-bcachefs-multi-encrypted.txt](https://github.com/NixOS/nixpkgs/files/12602315/installer-bcachefs-multi-encrypted.txt)
Now, the question is whether the problem is on our side or bcachefs' side...
