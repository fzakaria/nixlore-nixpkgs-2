From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Tue, 05 Jul 2022 13:59:03 +0000
Message-ID: <180191.c1175094948@nixpkgs.nixlore.dev>
In-Reply-To: <180191@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#issuecomment-1175094948
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The rules seem to be installed in `${solaar}/share/solaar/udev-rules.d/` as well. Do you want to deduplicate/remove them, or just leave it be?

The file is small for users who are already installing `solaar.out`. I'd keep it as is.
I think the split of udev rules is mainly for users who only wants the udev rules without pulling python libraries, but not the reverse.
