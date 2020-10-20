From: "sgillespie" <sgillespie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: network not working
Date: Tue, 20 Oct 2020 02:07:25 +0000
Message-ID: <97610.c712541925@nixpkgs.nixlore.dev>
In-Reply-To: <97610@nixpkgs.nixlore.dev>
References: <97610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97610#issuecomment-712541925
X-GitHub-Login: sgillespie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same thing, and I don't have any special DNS settings. I suspect it has something to do with:
```
Curl error 35: Cert handshake failed. verify result: UNITYTLS_X509VERIFY_FATAL_ERROR. error state: 7
```

EDIT: I found the issue; It's missing a dependency (`cacert`), if I can find time I'll create a PR tomorrow
