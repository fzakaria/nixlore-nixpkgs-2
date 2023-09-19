From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Tue, 19 Sep 2023 16:02:19 +0000
Message-ID: <255854.c1725951672@nixpkgs.nixlore.dev>
In-Reply-To: <255854@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#issuecomment-1725951672
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok problem solved, apparently `fetchFromGitHub` needs a different hash on darwin. Now it's fixed.
Moreover I can confirm that the program itself perfectly works, at least on `x86_64-linux`.

As far as I'm concerned it's mergeable.
