From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sunvox: fix hash, unmark as broken
Date: Sun, 02 May 2021 17:17:24 +0000
Message-ID: <121462.c830841472@nixpkgs.nixlore.dev>
In-Reply-To: <121462@nixpkgs.nixlore.dev>
References: <121462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121462#issuecomment-830841472
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you do any research why the hash changed? Is it intentional? Is it a reproducibility issue because the archive is generated on the fly? Until there isn't an answer for that question or a diff that there is nothing weird happening I don't feel comfortable merging this.

i detailed the reason for the change in the commit message.

> Also the maintainer did not react/notice even two months after the merge which means the person is not very active.

lots of people do not track unstable or don't update all the time. regardless, you failed to notify them of the change, which still makes it your fault.

> New contributors are inheriently less experienced which means mistakes are more likely to happen and when they slip review 

are you calling yourself a new contributor here? because if so, you should give up your commit rights because you clearly shouldn't have them if you're avoiding blame in this way. you're the one who made a giant pr with lots of completely unrelated change and merged it without review. nobody else did that.
