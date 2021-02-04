From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.10.1 -> 3.10.2
Date: Thu, 04 Feb 2021 18:35:00 +0000
Message-ID: <111919.c773519015@nixpkgs.nixlore.dev>
In-Reply-To: <111919@nixpkgs.nixlore.dev>
References: <111919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111919#issuecomment-773519015
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to confirm that it works on a non-NixOS system, but both the wrapped and non-wrapped binary print:

```
** (gthumb:8756): CRITICAL **: 19:31:24.445: Failed to parse arguments: Unable to initialize the Clutter backend: no available drivers found.
```

The current version fails with the same message though, so I suppose that is not caused by this update.
