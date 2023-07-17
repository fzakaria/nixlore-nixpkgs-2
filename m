From: "N00byEdge" <N00byEdge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sublime4 failed to build , caused by openssl_1_1 being marked insecure
Date: Mon, 17 Jul 2023 10:54:52 +0000
Message-ID: <239615.c1637888470@nixpkgs.nixlore.dev>
In-Reply-To: <239615@nixpkgs.nixlore.dev>
References: <239615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239615#issuecomment-1637888470
X-GitHub-Login: N00byEdge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar 
If I can "safely" disable a package marked as **insecure**, then something must be really wrong. I don't think anyone wants these to give them false positives. I also don't want to add an exclusion for this which later would give me a false sense of security, or I may forget to remove said exclusion.
