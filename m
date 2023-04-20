From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etesync-dav's dependencies fail to build
Date: Thu, 20 Apr 2023 07:13:21 +0000
Message-ID: <206852.c1515826280@nixpkgs.nixlore.dev>
In-Reply-To: <206852@nixpkgs.nixlore.dev>
References: <206852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206852#issuecomment-1515826280
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue persists:
```
error: builder for '/nix/store/52a3sk95azz37iyfb1ygi0x4bk38ipkd-python3.10-flask-2.2.2.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       > Executing pipInstallPhase
       > /build/Flask-2.2.2/dist /build/Flask-2.2.2
       > Processing ./Flask-2.2.2-py3-none-any.whl
       > Requirement already satisfied: click>=8.0 in /nix/store/pyf231v4sz932nj0xgj190fpjlp3c1lw-python3.10-click-8.1.3/lib/python3.10/site-packages (from Flask==2.2.2) (8.1.3)
       > Requirement already satisfied: itsdangerous>=2.0 in /nix/store/z3qzj6m50j8nlpahkdy3vzn0dm5jivhw-python3.10-itsdangerous-2.1.2/lib/python3.10/site-packages (from Flask==2.2.2) (2.1.2)
       > Requirement already satisfied: Jinja2>=3.0 in /nix/store/lrlccs4q1n86wm409rj9xbn5jn1cirq0-python3.10-Jinja2-3.1.2/lib/python3.10/site-packages (from Flask==2.2.2) (3.1.2)
       > ERROR: Could not find a version that satisfies the requirement Werkzeug>=2.2.2 (from flask) (from versions: none)
       > ERROR: No matching distribution found for Werkzeug>=2.2.2
       >
```
