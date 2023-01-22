From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Sun, 22 Jan 2023 14:10:56 +0000
Message-ID: <210205.c1399498965@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1399498965
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe we're on the same page then. My opinion on the matter has changed since I initially submitted this PR. I have no problem with leaving the default settings untouched in that case (but at least console.font should be set to something consistent no matter the size), and keeping the `null` handling I've introduced.
