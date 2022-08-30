From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baserow: unbreak the backend
Date: Tue, 30 Aug 2022 02:02:57 +0000
Message-ID: <188872.c1231054921@nixpkgs.nixlore.dev>
In-Reply-To: <188872@nixpkgs.nixlore.dev>
References: <188872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188872#issuecomment-1231054921
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As in #182692, you can perhaps add

```
sed 's/\[standard\]//' -i requirements/base.in requirements/base.txt
```

to postPatch.
