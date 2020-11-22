From: "afreakk" <afreakk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: broken by recent upgrade of python3Packages.colorama
Date: Sun, 22 Nov 2020 10:12:06 +0000
Message-ID: <104421.c731725162@nixpkgs.nixlore.dev>
In-Reply-To: <104421@nixpkgs.nixlore.dev>
References: <104421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104421#issuecomment-731725162
X-GitHub-Login: afreakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

awscli1 is also affected
```
/build/awscli-1.18.150/dist /build/awscli-1.18.150
Converting ulink to link. (sec-release-19.03)
Converting release-notes/rl-1909.adoc to DocBook ...
Converting release-notes/rl-2003.adoc to DocBook ...
DEPRECATION: The -b/--build/--build-dir/--build-directory option is deprecated. pip 20.3 will remove support for this functionality. A possible replacement is use the TMPDIR/TEMP/TMP environment variable, possibly combined with --no-clean. You can find discussion regarding this at https://github.com/pypa/pip/issues/8333.
Processing ./awscli-1.18.150-py2.py3-none-any.whl
Requirement already satisfied: rsa<=4.5.0,>=3.1.2 in /nix/store/wm9li6n9kkxdzx7b0ycxynrj9n99kh42-python3.8-rsa-3.4.2/lib/python3.8/site-packages (from awscli==1.18.150) (3.4.2)
ERROR: Could not find a version that satisfies the requirement colorama<0.4.4,>=0.2.5 (from awscli==1.18.150) (from versions: none)
ERROR: No matching distribution found for colorama<0.4.4,>=0.2.5 (from awscli==1.18.150)
Converting release-notes/rl-2009.adoc to DocBook ...
builder for '/nix/store/k3yad1sm73hll8wkz9l777c88338j4qx-awscli-1.18.150.drv' failed with exit code 1
```
