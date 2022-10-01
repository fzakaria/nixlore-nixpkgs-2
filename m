From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 78 fonts: Fix build after #173430 changed postFetch semantics
Date: Sat, 01 Oct 2022 15:15:30 +0000
Message-ID: <193478.c1264394909@nixpkgs.nixlore.dev>
In-Reply-To: <193478@nixpkgs.nixlore.dev>
References: <193478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193478#issuecomment-1264394909
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why extracting everything into $out and then removing and re-arranging things already in $out is preferable to directly extracting only the desired content exactly where it should go.  It's extra I/O, it's more complex to read and understand, and it's more likey to require updating as the contents of these archives change over time.
