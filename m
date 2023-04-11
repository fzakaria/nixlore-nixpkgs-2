From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Tue, 11 Apr 2023 22:55:05 +0000
Message-ID: <225322.c1504229021@nixpkgs.nixlore.dev>
In-Reply-To: <225322@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#issuecomment-1504229021
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, now I at least know for certain that the error happens because of the read-only filesystem.
If I manually download the archive and start the binary via `steam-run`, it works. When I recursively set the folder to read-only I get the same error. And it doesn't matter if `-profile` references a writable directory, it'll still fail if the browser's folder is read-only.

I'm not sure how to tackle this issue, though.
