From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "lib/types: remove loaOf"
Date: Thu, 29 Dec 2022 00:08:21 +0000
Message-ID: <208171.c1366991360@nixpkgs.nixlore.dev>
In-Reply-To: <208171@nixpkgs.nixlore.dev>
References: <208171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208171#issuecomment-1366991360
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question. I don't think it has been formalized, but a good deprecation process is:
1. introduce the alternative
2. when the alternative is available in all supported versions, add a warning explaining the migration
3. when the warning has been applied in all supported versions, turn the warning into an error, removing the implementation
4. never, or after years, remove the error stub
