From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame: 2.2.0 -> 2.4.0
Date: Mon, 15 Jan 2024 09:52:31 +0000
Message-ID: <237941.r1821328299@nixpkgs.nixlore.dev>
In-Reply-To: <237941@nixpkgs.nixlore.dev>
References: <237941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237941#pullrequestreview-1821328299
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

pygame 2.5.2 was released and merged in https://github.com/NixOS/nixpkgs/pull/271586. Is there any reason to keep 2.4.0?

2.5.2 on master fails to build, could you fix it if 2.4.0 is not needed?
distutils and buildconfig module not found
<pre>
Traceback (most recent call last):
  File "/build/source/buildconfig/config.py", line 207, in main
    import config_unix as CFG
  File "/build/source/buildconfig/config_unix.py", line 7, in <module>
    from distutils.sysconfig import get_python_inc
ModuleNotFoundError: No module named 'distutils'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/build/source/buildconfig/config.py", line 247, in <module>
    main()
  File "/build/source/buildconfig/config.py", line 209, in main
    import buildconfig.config_unix as CFG
ModuleNotFoundError: No module named 'buildconfig'
</pre>
