From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox hardware video acceleration failes due to missing kcmp() system call
Date: Sat, 06 Feb 2021 12:33:14 +0000
Message-ID: <112082.c774470811@nixpkgs.nixlore.dev>
In-Reply-To: <112082@nixpkgs.nixlore.dev>
References: <112082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112082#issuecomment-774470811
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds OK at a quick look, but it would be nice to test it fixes the acceleration before merging that.  (even though it seems more about mesa using the syscall than about firefox)

EDIT: we may need to be careful about different kernel versions, perhaps enabling just since some version.
