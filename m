From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dwarf Fortress does not display window contents on macOS
Date: Tue, 13 Dec 2022 12:04:09 +0000
Message-ID: <204851.c1348382889@nixpkgs.nixlore.dev>
In-Reply-To: <204851@nixpkgs.nixlore.dev>
References: <204851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204851#issuecomment-1348382889
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have tested the files from the official website first, since it turns out it has the same issue. Changing PRINT_MODE to STANDARD made it display correctly.

I don't know if the init.txt should still be patched in nixpkgs to include this so that you can leave the link to the store for the file. Feel free to close this otherwise.
