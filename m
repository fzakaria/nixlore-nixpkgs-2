From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: Cannot import `tkinter`
Date: Wed, 21 Jun 2023 19:55:22 +0000
Message-ID: <238990.c1601585166@nixpkgs.nixlore.dev>
In-Reply-To: <238990@nixpkgs.nixlore.dev>
References: <238990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238990#issuecomment-1601585166
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rebuilt 3.10.12 and the issue was gone.
> 
> Conclusion: the official binary cache is shipping a faulty `python3.override { x11Support = true; }`.

Indeed peculiar! Could you make the extra diff compare the logs?
