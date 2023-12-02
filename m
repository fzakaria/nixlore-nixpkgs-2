From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses-5's symlink approach to providing libtinfo.so is broken
Date: Sat, 02 Dec 2023 18:59:46 +0000
Message-ID: <89769.c1837229043@nixpkgs.nixlore.dev>
In-Reply-To: <89769@nixpkgs.nixlore.dev>
References: <89769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89769#issuecomment-1837229043
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> adds ncurses5/6 to LD_LIBRARY_PATH in buildfhsenv might be a good short term fix.

since adding `/usr/lib` to LD_LIBRARY_PATH was removed as part of https://github.com/NixOS/nixpkgs/pull/263201 , so just not to recreate the same problem as that PR solved - can i somehow easily add only particular libs? or do i have to create an extra dir with just those ncurses libs to add it to LD_LIBRARY_PATH in a clean way?
