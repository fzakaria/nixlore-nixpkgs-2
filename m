From: "jtcoolen" <jtcoolen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonvpn-cli-ng: 2.2.2 -> 2.2.4
Date: Fri, 26 Jun 2020 10:25:38 +0000
Message-ID: <91328.c650107269@nixpkgs.nixlore.dev>
In-Reply-To: <91328@nixpkgs.nixlore.dev>
References: <91328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91328#issuecomment-650107269
X-GitHub-Login: jtcoolen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, if you didn't change the hash then it didn't build the new executable. Check its version with -v.
So please change the hash as explained above (it should be `08yca0a0prrnrc7ir7ajd56yxvxpcs4m1k8f5kf273f5whgr7wzw`).
Then add the python library jinja2 to the `propagatedBuildInputs` since it has been introduced in the meantime.
