From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: remove chromaprint
Date: Thu, 08 Sep 2022 07:35:43 +0000
Message-ID: <190213.c1240341256@nixpkgs.nixlore.dev>
In-Reply-To: <190213@nixpkgs.nixlore.dev>
References: <190213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190213#issuecomment-1240341256
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But will the `sed` invocation not break `requirements.txt`? I'd say do this instead:
```
sed -i -e '/chromaprint/d' requirements.txt
```
