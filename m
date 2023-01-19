From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.locust: init at 2.14.1
Date: Thu, 19 Jan 2023 04:56:06 +0000
Message-ID: <199746.c1396439904@nixpkgs.nixlore.dev>
In-Reply-To: <199746@nixpkgs.nixlore.dev>
References: <199746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199746#issuecomment-1396439904
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not work:
```
error: builder for '/nix/store/ps9wmd9zal6cci106hlg1cgd2qj7lad4-python3.11-locustio-2.14.1.drv' failed with exit code 1;
       last 10 log lines:
       > adding 'locust-0.0.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./locust-0.0.0-py3-none-any.whl
       > ERROR: Could not find a version that satisfies the requirement gevent>=20.12.1 (from locust) (from versions: none)
       > ERROR: No matching distribution found for gevent>=20.12.1
       > 
       For full logs, run 'nix log /nix/store/ps9wmd9zal6cci106hlg1cgd2qj7lad4-python3.11-locustio-2.14.1.drv'.
error: builder for '/nix/store/77pww50w9a9rw462g2mdsckd7s4svv6b-python3.10-locustio-2.14.1.drv' failed with exit code 1;
       last 10 log lines:
       > Rewriting #!/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9/bin/python3.10 to #!/nix/store/abax98471z8fshv4b9p46bkh3lxmpy0z-python3-3.10.9
       > wrapping `/nix/store/lpskblj1qz49c0373vxqglzl9h8v374j-python3.10-locustio-2.14.1/bin/locust'...
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > mypy: install_deps> python -I -m pip install mypy==0.981
       > mypy: exit 1 (8.69 seconds) /build/source> python -I -m pip install mypy==0.981 pid=337
       >   mypy: FAIL code 1 (9.08 seconds)
       >   evaluation failed :( (9.34 seconds)
       > 
       For full logs, run 'nix log /nix/store/77pww50w9a9rw462g2mdsckd7s4svv6b-python3.10-locustio-2.14.1.drv'.
```

Can you explain how you are testing and confirm it works for you? I used `nixpkgs-review` to check.
