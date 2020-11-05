From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] WIP: Python: wrap and patch using `requiredPythonModules` instead of `propagatedBuildInputs`
Date: Thu, 05 Nov 2020 17:49:26 +0000
Message-ID: <102613.c722536220@nixpkgs.nixlore.dev>
In-Reply-To: <102613@nixpkgs.nixlore.dev>
References: <102613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102613#issuecomment-722536220
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given Nixpkgs will be fixed directly, it will only create warnings for user packages, which is I think acceptable. Also, it is possible to check whether `requiredPythonModules` is set, and only warn when not set.

There's also example and documentation that lives outside of the repo as well. for example, https://www.youtube.com/watch?v=jXd-hkP4xnU 

Please let me try to come up with a decent deprecation mechanism. People who do have out of tree packages will have a really painful time trying to debug why python packages don't seem to be available.
