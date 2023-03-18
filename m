From: "rvanlaar" <rvanlaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: quickbms
Date: Sat, 18 Mar 2023 17:10:22 +0000
Message-ID: <221875.c1474916560@nixpkgs.nixlore.dev>
In-Reply-To: <221875@nixpkgs.nixlore.dev>
References: <221875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221875#issuecomment-1474916560
X-GitHub-Login: rvanlaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's possible that this package just isn't buildable
One of the errors encountered is:

```perform.c:1394:109: error: 'RSA_SSLV23_PADDING' undeclared (first use in this function); did you mean 'RSA_NO_PADDING'?```

`RSA_SSLV23_PADDING` is not supported in recent openssl versions.
