From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.getExe': check arguments
Date: Sat, 14 Oct 2023 21:27:27 +0000
Message-ID: <260971.c1763185469@nixpkgs.nixlore.dev>
In-Reply-To: <260971@nixpkgs.nixlore.dev>
References: <260971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260971#issuecomment-1763185469
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We don't really need to specify that this originates from `getExe'` as this will generate a trace anyway

ah yes it's very clear with a `--show-trace`

same thing with using `${x}` I thought the error wouldn't be less clear  if `x` cannot be coerced into a string
