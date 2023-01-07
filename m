From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaufkauflist: init at 1.0.0
Date: Sat, 07 Jan 2023 19:50:31 +0000
Message-ID: <208964.c1374590620@nixpkgs.nixlore.dev>
In-Reply-To: <208964@nixpkgs.nixlore.dev>
References: <208964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208964#issuecomment-1374590620
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I have decided against putting `pb_schema.json` in the result to be conformant with the way cinny and element-web do things and because there could be a package in the future to set up the database and that shouldn't be in this package. So, I'll be removing that.
