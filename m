From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: remove default library path
Date: Wed, 16 Jun 2021 17:29:46 +0000
Message-ID: <127106.c862571405@nixpkgs.nixlore.dev>
In-Reply-To: <127106@nixpkgs.nixlore.dev>
References: <127106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127106#issuecomment-862571405
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is really important. Last time we caught a potential security issue.
This one looks ok though. Maybe @lheckemann can also have a look at the C++ code?

I wish it used `std::string` memory-safe operations, but no need to rewrite the JVM ;)
