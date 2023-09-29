From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Postman throws OpenSSL error
Date: Fri, 29 Sep 2023 17:10:36 +0000
Message-ID: <258007.c1741235511@nixpkgs.nixlore.dev>
In-Reply-To: <258007@nixpkgs.nixlore.dev>
References: <258007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258007#issuecomment-1741235511
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this specific issue might crop up if the server doesn't support TLS: https://stackoverflow.com/questions/62658941/error-write-eproto-34557064error100000f7ssl-routinesopenssl-internalwrong . Given that you're running a local HTTP server this is my guess as to what's happening.
