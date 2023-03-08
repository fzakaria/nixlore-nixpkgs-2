From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rootcint not available
Date: Wed, 08 Mar 2023 21:45:21 +0000
Message-ID: <220160.c1460918507@nixpkgs.nixlore.dev>
In-Reply-To: <220160@nixpkgs.nixlore.dev>
References: <220160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220160#issuecomment-1460918507
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's still there in `/nix/store/8w34q85dfpwvqam09vvv99h98l4j9251-root-6.26.10/bin` built from a3d745e701c337e65ef467d5a9400d9336a303a1 (on branch release-22.11), but not in `/nix/store/f9ib3wh2shbrwldcx58mvy0fyg80ci4k-root-6.26.10` built from d0d55259081f0b97c828f38559cad899d351cad1 (on bratch master).

```console
bash-5.1$ ls /nix/store/8w34q85dfpwvqam09vvv99h98l4j9251-root-6.26.10/bin
genreflex           rootls
hadd                rootmkdir
hist2workspace      rootmv
prepareHistFactory  rootnb.exe
proofserv           rootn.exe
proofserv.exe       rootprint
rmkdepend           rootrm
root                roots
rootbrowse          roots.exe
rootcint            rootslimtree
rootcling           setxrd.csh
root-config         setxrd.sh
rootcp              thisroot.csh
rootdrawtree        thisroot.fish
rooteventselector   thisroot.sh
root.exe            xpdtest
```
