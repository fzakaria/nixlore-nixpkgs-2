From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Sat, 07 Nov 2020 17:47:47 +0000
Message-ID: <102613.c723474263@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-723474263
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a better name than `requiredPythonModules`? First thing I would ask when I see it is "required for what"?

I think `required` is implicit in it being defined at all. `pythonModules` would suffice, if they weren't required, then they wouldn't be listed.

Also, I would prefer calling it `pythonPackages`, as some packages such as `setuptools` can export many top-level modules; and our level of abstraction is a package, not individual modules.
