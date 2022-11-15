From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-unwrapped: 106.0.5 -> 107.0
Date: Tue, 15 Nov 2022 00:19:10 +0000
Message-ID: <201201.c1314582915@nixpkgs.nixlore.dev>
In-Reply-To: <201201@nixpkgs.nixlore.dev>
References: <201201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201201#issuecomment-1314582915
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This PR broke vaapi for me.~~  EDIT: not this PR, I'm sorry.
```
[GFX1-]: glxtest: VA-API test failed: failed to initialise VAAPI connection.
```

(I re-tested on nixpkgs master that it works there, same profile+OS, etc.)
