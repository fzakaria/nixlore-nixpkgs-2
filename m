From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radare2: add patch for CVE-2021-32613
Date: Mon, 31 May 2021 12:23:03 +0000
Message-ID: <125066.c851454618@nixpkgs.nixlore.dev>
In-Reply-To: <125066@nixpkgs.nixlore.dev>
References: <125066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125066#issuecomment-851454618
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the original patch I'm quite happy about it too - it simply omits free'ing the object (`section`) which it will have just successfully appended to the list @ `marshal.c:1181`, in a function that hasn't seen any other changes since 5.2.0.
