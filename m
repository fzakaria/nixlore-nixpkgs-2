From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gns3-server: fix build, use buildPythonApplication
Date: Sat, 12 Feb 2022 20:25:20 +0000
Message-ID: <159321.c1037453411@nixpkgs.nixlore.dev>
In-Reply-To: <159321@nixpkgs.nixlore.dev>
References: <159321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159321#issuecomment-1037453411
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gns3-gui is also broken, probably for the same reason:

```
error: builder for '/nix/store/8kanp9n2m9lg61hyyrv2z3g0c6qyi0b2-python3.9-gns3-gui-2.2.29.drv' failed with exit code 1;
       last 10 log lines:
       > glibPreInstallPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./gns3_gui-2.2.29-py3-none-any.whl
       > Requirement already satisfied: setuptools in /nix/store/0xxs98jm9dpvybfgh7kghdq8ayvkp87m-python3.9-setuptools-57.2.0/lib/python3.9/site-packages (from gns3-gui==2.2.29) (57.2.0.post0)
       > Requirement already satisfied: psutil==5.8.0 in /nix/store/3la15bdsf7j3gdr74nc3zj2awdhfmhh0-python3.9-psutil-5.8.0/lib/python3.9/site-packages (from gns3-gui==2.2.29) (5.8.0)
       > Requirement already satisfied: distro==1.6.0 in /nix/store/b9wnll5nvn8cdp1vdmxa53cycbj7s38s-python3.9-distro-1.6.0/lib/python3.9/site-packages (from gns3-gui==2.2.29) (1.6.0)
       > ERROR: Could not find a version that satisfies the requirement jsonschema==3.2.0 (from gns3-gui) (from versions: none)
       > ERROR: No matching distribution found for jsonschema==3.2.0
       For full logs, run 'nix log /nix/store/8kanp9n2m9lg61hyyrv2z3g0c6qyi0b2-python3.9-gns3-gui-2.2.29.drv'.
error: 1 dependencies of derivation '/nix/store/j0ccvkvdwyvd2k630ir9l7qg3g877zw7-system-path.drv' failed to build
```
