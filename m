From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ephemeral rootfs setup: root user doesn't get password set
Date: Tue, 03 Jan 2023 17:46:40 +0000
Message-ID: <208766.c1370055613@nixpkgs.nixlore.dev>
In-Reply-To: <208766@nixpkgs.nixlore.dev>
References: <208766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208766#issuecomment-1370055613
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for digging into that @tejing1!
> 
> I feel like `initialHashedPassword` shouldn't overwrite `hashedPassword` if its already set in general

I agree with that. If I set a hashedPassword I expect it to be set. That's why I originally just used hashedPassword and did not set ```initialHashedPassword = null;```
