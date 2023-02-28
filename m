From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: init at 0.2.0
Date: Tue, 28 Feb 2023 22:40:30 +0000
Message-ID: <218422.c1449036671@nixpkgs.nixlore.dev>
In-Reply-To: <218422@nixpkgs.nixlore.dev>
References: <218422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218422#issuecomment-1449036671
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the ofborg-eval failure is because of cargoLock.lockFile referencing something inside `src`. Should not be an issue if we can use `cargoHash` instead. So this could be related to #218424
