From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: global use of stdenv adapter withCFlags is broken
Date: Tue, 11 Apr 2023 20:18:20 +0000
Message-ID: <225740.c1504037798@nixpkgs.nixlore.dev>
In-Reply-To: <225740@nixpkgs.nixlore.dev>
References: <225740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225740#issuecomment-1504037798
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm so far that the evaluation is working fine again (cherry-picked the PR to my custom branch), but i was not yet able to catch a gcc with the desired cflag included, which i somehow find a bit suspicious (but possibly i am to early in the bootstrap).
