From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Wed, 13 Apr 2022 10:59:19 +0000
Message-ID: <165484.c1097913842@nixpkgs.nixlore.dev>
In-Reply-To: <165484@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#issuecomment-1097913842
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, forgot that.

I don't know mpi or how to fix the error. 

```
The value of the MCA parameter "plm_rsh_agent" was set to a path
that could not be found:

  plm_rsh_agent: ssh : rsh

Please either unset the parameter, or check that the path is correct
```

I would suggest to add the 4 tests to `disabledTests` which together with pytestCheckHook ignores the tests.
