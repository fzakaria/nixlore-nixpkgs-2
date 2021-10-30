From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discussion: give elixir services an easy way to get an iex shell (for debugging)
Date: Sat, 30 Oct 2021 22:11:06 +0000
Message-ID: <143844.c955600280@nixpkgs.nixlore.dev>
In-Reply-To: <143844@nixpkgs.nixlore.dev>
References: <143844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143844#issuecomment-955600280
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking of using the `remote` script provided by a release. I mistakenly thought that all the environment variables and secrets had to be set the same. However it might be that you just need the `RELEASE_COOKIE` and the node name. I'm going to do some testing in that direction. Thank you for the pointers.

The minimum test is to try to let the user supply the cookie and see if that works. If it does, then the 'better' solution is to find a way to securely share the cookie. (for me that would just be the cherry on the cake).
