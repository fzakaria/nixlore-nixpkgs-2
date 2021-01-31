From: "jtcoolen" <jtcoolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli: 2.2.4 -> 2.2.6
Date: Sun, 31 Jan 2021 11:10:36 +0000
Message-ID: <110340.c770364937@nixpkgs.nixlore.dev>
In-Reply-To: <110340@nixpkgs.nixlore.dev>
References: <110340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110340#issuecomment-770364937
X-GitHub-Login: jtcoolen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the protonvpn-gui package is missing a `doCheck = false;` line. Can we merge this change first and take care of the latter in a subsequent pull request, please? @SuperSandro2000
