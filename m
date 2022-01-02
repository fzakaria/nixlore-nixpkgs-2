From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging-next] awscli: fix
Date: Sun, 02 Jan 2022 01:18:34 +0000
Message-ID: <153136.c1003647123@nixpkgs.nixlore.dev>
In-Reply-To: <153136@nixpkgs.nixlore.dev>
References: <153136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153136#issuecomment-1003647123
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nimbo` will need to be addressed as well

```
       > pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'PyYAML':
       >   PyYAML 5.4.1 (/nix/store/fi4vpm0mqbcwhqrnwfl06zv85vsa7v98-python3.9-PyYAML-5.4.1/lib/python3.9/site-packages)
       >   PyYAML 6.0 (/nix/store/qpxjvij39nrs1zaha9fsb8sbcpa90w7g-python3.9-PyYAML-6.0/lib/python3.9/site-packages)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/0v58v68wx0qksrbhc2yrkzdb7iwrli8z-nimbo-0.2.4.drv'.
       ```
