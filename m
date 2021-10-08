From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Fri, 08 Oct 2021 04:49:12 +0000
Message-ID: <101229.c938341007@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-938341007
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Came here after trying to upgrade Tailscale to 1.16.0, and discovering that it's impossible because it requires Go >=1.17, buildGo117Module is disabled, and I _think_ this is the remaining blocker for reenabling it?

It's not clear to me from the issue history: is someone working on this? If not, what's the next step? I don't macOS much, but if someone has some general directions I'm willing to try.
