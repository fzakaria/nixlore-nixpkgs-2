From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bloop: 1.3.4 -> 1.4.3
Date: Thu, 16 Jul 2020 23:35:10 +0000
Message-ID: <91758.c659734763@nixpkgs.nixlore.dev>
In-Reply-To: <91758@nixpkgs.nixlore.dev>
References: <91758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91758#issuecomment-659734763
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wrapping doesn't seem to work, but doing `propagatedBuildInputs = [ openjdk.jre ];` does work
