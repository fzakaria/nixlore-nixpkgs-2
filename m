From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell crashes on login
Date: Mon, 29 May 2023 19:46:49 +0000
Message-ID: <234265.c1567461858@nixpkgs.nixlore.dev>
In-Reply-To: <234265@nixpkgs.nixlore.dev>
References: <234265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234265#issuecomment-1567461858
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With valgrind enabled it doesn't crash. I've tried many times and the login just worked. When I rolled back the changes it crashed again on the first try. Might be a race condition of sorts.
