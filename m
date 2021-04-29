From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subversion: 1.12.2 -> 1.14.1
Date: Thu, 29 Apr 2021 09:22:05 +0000
Message-ID: <120731.c829077472@nixpkgs.nixlore.dev>
In-Reply-To: <120731@nixpkgs.nixlore.dev>
References: <120731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120731#issuecomment-829077472
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 The subversionClient is just an overriden version of the subversion package.

The error is
```
SWIG python disabled at configure time: py3c library not found
```

would need to be added to pythonpackages set propably.
