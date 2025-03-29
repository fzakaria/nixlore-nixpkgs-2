From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve logging when running fetchUrl
Date: Sat, 29 Mar 2025 07:50:05 +0000
Message-ID: <156930.c2763217607@nixpkgs.nixlore.dev>
In-Reply-To: <156930@nixpkgs.nixlore.dev>
References: <156930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156930#issuecomment-2763217607
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the best I could find was a to use something like `curl --location --silent  https://archive.org/download/ut-goty/UT_GOTY_CD1.iso | pv --interval 2 > /dev/null` to get regular updates on the transferred amount. That is missing the information about the total download size, but might still be better than what we have currently.
