From: "fanzeyi" <fanzeyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Tue, 16 Feb 2021 05:28:38 +0000
Message-ID: <105038.c779591378@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-779591378
X-GitHub-Login: fanzeyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~It works on Homebrew because they manually applied the patch:~~

~~https://github.com/Homebrew/homebrew-core/blob/012fff6f2506fc351fc04b5bb1516669614bcd19/Formula/python%403.9.rb#L78-L86~~

Nevermind, I was distracted while reading through the Homebrew's commit history, this has been removed in their 3.9.1 update. I'm still not sure why Homebrew's Python 3.9.1 works but not nix
