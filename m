From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 07 Jan 2023 16:44:07 +0000
Message-ID: <208964.c1374537218@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374537218
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure about the structure of the `result`. FWIF, cinny also just puts everything in the top level without any `bin`, `share` or `lib`.

as I mentioned there ^, this package doesn't have executables in that sense, just the HTML, etc. files of a website and a database schema. ^ I mentioned that other packages do this as well. I don't want to include the webserver in the package because I want people to use their webserver of choice. If you could only run the website with the webserver included in the package then people might proxy it and you would have more latency.
