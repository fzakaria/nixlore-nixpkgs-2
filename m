From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polybar: 3.5.7 -> 3.6.0
Date: Thu, 03 Mar 2022 04:29:47 +0000
Message-ID: <162567.c1057655983@nixpkgs.nixlore.dev>
In-Reply-To: <162567@nixpkgs.nixlore.dev>
References: <162567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162567#issuecomment-1057655983
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

duplicate of #162550

>  so I just turned that setting off with `-DBUILD_CONFIG=off`

I instead opted to patch it so it goes to `$out` and have polybar read that in my PR.
