From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yaramod: init at 3.12.2
Date: Sat, 21 Jan 2023 09:13:16 +0000
Message-ID: <211504.c1399213609@nixpkgs.nixlore.dev>
In-Reply-To: <211504@nixpkgs.nixlore.dev>
References: <211504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211504#issuecomment-1399213609
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211504` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python311Packages.yaramod

  1 package built:

- python310Packages.yaramod
```bash
error: builder for '/nix/store/x06rihw9jcirx0w8qvawaqybamqjnfqw-python3.11-yaramod-3.12.2.drv' failed with exit code 1;
       last 10 log lines:
       >   File "/nix/store/i6fyrqgmmix4ysq5gpi277sz675kj5gz-python3.11-setuptools-65.6.3/lib/python3.11/site-packages/setuptools/dist.py", line 1208, in run_command
       >     super().run_command(command)
       >   File "/nix/store/i6fyrqgmmix4ysq5gpi277sz675kj5gz-python3.11-setuptools-65.6.3/lib/python3.11/site-packages/setuptools/_distutils/dist.py", line 988, in run_command
       >     cmd_obj.run()
       >   File "setup.py", line 109, in run
       >     subprocess.check_call(build_cmd)
       >   File "/nix/store/hi1kv51l7rba36vqr3gf6wcpg57aiy3y-python3-3.11.1/lib/python3.11/subprocess.py", line 413, in check_call
       >     raise CalledProcessError(retcode, cmd)
       > subprocess.CalledProcessError: Command '['cmake', '--build', '.', '--', '-j12']' returned non-zero exit status 2.
       > /nix/store/chilfhdcsnmwjl7igrw26j1lrc0zar35-stdenv-linux/setup: line 1570: pop_var_context: head of shell_variables not a function context
```
#211343
