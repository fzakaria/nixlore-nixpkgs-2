From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Fri, 26 Apr 2024 10:50:46 +0000
Message-ID: <202025.c2079150995@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-2079150995
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gephi shows, in the bottom right corner when clicking on a red street sign, this error message:

```
com.jogamp.opengl.GLException: Profile GL2 is not available on null, but: []
```

The `export LIBGL_ALWAYS_SOFTWARE=1` doesn't have any effect but maybe I am not using it right.
