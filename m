From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support pluggable ethernet devices (avoid "Timed out while waiting for device")
Date: Fri, 29 Nov 2024 09:59:44 +0000
Message-ID: <154737.c2507467033@nixpkgs.nixlore.dev>
In-Reply-To: <154737@nixpkgs.nixlore.dev>
References: <154737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154737#issuecomment-2507467033
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've attempted to resurrect #155017 in #360092. Instead of removing the `bindsTo`, I removed the `wantedBy`. I also incorporated the requested change around the option `description`. We can continue discussion there as-needed, so far it _appears_ to work on my machine -- although I haven't done thorough testing.
