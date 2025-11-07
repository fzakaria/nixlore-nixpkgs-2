From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Fri, 07 Nov 2025 19:14:12 +0000
Message-ID: <208951.c3504400063@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3504400063
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilding from another machine seems to work, sometimes. But then the corrupted signature has been seen on different parts of the closure. Still not sure if there is something about the machine state that causes it or if it is purely random. Also investigating if it is only for a specific range of Nixpkgs revs.
