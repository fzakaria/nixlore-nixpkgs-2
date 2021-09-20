From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.libarcus: fix build against protobuf 3.18+
Date: Mon, 20 Sep 2021 12:48:18 +0000
Message-ID: <138565.c922896275@nixpkgs.nixlore.dev>
In-Reply-To: <138565@nixpkgs.nixlore.dev>
References: <138565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138565#issuecomment-922896275
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `return` in the error case looks a bit fishy to me, but as long as it works I'm happy.  Did you try cura?
