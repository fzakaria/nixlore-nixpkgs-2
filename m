From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.flask-talisman: 0.8.1 -> 1.0.0
Date: Sun, 20 Mar 2022 18:03:31 +0000
Message-ID: <164776.r915134064@nixpkgs.nixlore.dev>
In-Reply-To: <164776@nixpkgs.nixlore.dev>
References: <164776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164776#pullrequestreview-915134064
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

breaks only downstream package
```
error: builder for '/nix/store/412fpxn4hib2ylgah3kql6rjrv9k16kw-python3.10-ihatemoney-5.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/ihatemoney-5.1.1/dist /build/ihatemoney-5.1.1
       > Processing ./ihatemoney-5.1.1-py3-none-any.whl
       > Requirement already satisfied: Flask-RESTful<1,>=0.3.9 in /nix/store/xv7y36aqwkhli9a9532r02dw6lfs5k4z-python3.10-Flask-RESTful-0.3.9/lib/python3.10/site-packages (from ihatemoney==5.1.1) (0.3.9)
       > Requirement already satisfied: email-validator<2,>=1.0 in /nix/store/dfqd418p2ynyd6h4yc0qd2j0dda1if30-python3.10-email-validator-1.1.3/lib/python3.10/site-packages (from ihatemoney==5.1.1) (1.1.3)
       > ERROR: Could not find a version that satisfies the requirement Flask-Talisman<1,>=0.8 (from ihatemoney) (from versions: none)
       > ERROR: No matching distribution found for Flask-Talisman<1,>=0.8
       For full logs, run 'nix log /nix/store/412fpxn4hib2ylgah3kql6rjrv9k16kw-python3.10-ihatemoney-5.1.1.drv'.
error: 2 dependencies of derivation '/nix/store/mfry5k1i1q3zsxpaz1449ji01wfabqbg-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/164776

2 packages failed to build:
python310Packages.ihatemoney python39Packages.ihatemoney

2 packages built:
python310Packages.flask-talisman python39Packages.flask-talisman
```
