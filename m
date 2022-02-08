From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xyce 7.4 (second attempt)
Date: Tue, 08 Feb 2022 14:20:52 +0000
Message-ID: <155108.c1032661313@nixpkgs.nixlore.dev>
In-Reply-To: <155108@nixpkgs.nixlore.dev>
References: <155108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155108#issuecomment-1032661313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xyce fails to build

```
Testing restricted mode for {,r}epstopdf
!!! Error: Option forbidden in restricted mode: --gscmd
resolvers       | resolving | variable 'SELFAUTOLOC' set to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/bin'
resolvers       | resolving | variable 'SELFAUTODIR' set to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021'
resolvers       | resolving | variable 'SELFAUTOPARENT' set to '/nix/store'
resolvers       | resolving | variable 'TEXMFCNF' set to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c'
resolvers       | resolving | variable 'TEXMF' set to ''
resolvers       | resolving | variable 'TEXOS' set to 'n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021'
resolvers       | resolving |
resolvers       | resolving | using configuration specification '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c'
resolvers       | resolving |
resolvers       | resolving | looking for regular 'texmfcnf.lua' on given path '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c' from specification '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c'
resolvers       | resolving | found regular configuration file '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c/texmfcnf.lua'
resolvers       | resolving |
resolvers       | resolving | loading configuration file '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c/texmfcnf.lua'
resolvers       | resolving |
resolvers       | resolving | locating list of 'home:.texlive2021/texmf-config' (runtime) (tree:///home:.texlive2021/texmf-config)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'tree', argument 'tree:///home:.texlive2021/texmf-config'
resolvers       | trees | locator 'home:.texlive2021/texmf-config' not found
resolvers       | resolving | locating list of 'home:texmf' (runtime) (tree:///home:texmf)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'tree', argument 'tree:///home:texmf'
resolvers       | trees | locator 'home:texmf' not found
resolvers       | resolving | locating list of '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config'
resolvers       | files | file locator '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config' found as '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config'
resolvers       | resolving | hash '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config' appended
resolvers       | resolving | locating list of '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var'
resolvers       | files | file locator '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var' found as '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var'
resolvers       | resolving | hash '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var' appended
resolvers       | resolving | locating list of '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-project' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-project'
resolvers       | files | file locator '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-project' not found
resolvers       | resolving | locating list of '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-fonts' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-fonts'
resolvers       | files | file locator '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-fonts' not found
resolvers       | resolving | locating list of '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local'
resolvers       | files | file locator '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local' found as '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local'
resolvers       | resolving | hash '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local' appended
resolvers       | resolving | locating list of '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf' (cached)
resolvers       | methods | resolving, method 'locators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf'
resolvers       | files | file locator '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf' found as '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf'
resolvers       | resolving | hash '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf' appended
resolvers       | resolving |
resolvers       | methods | resolving, method 'generators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config'
resolvers       | expansions | scanning path '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config', branch '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config'
resolvers       | expansions | 2 files found on 1 directories with 1 uppercase remappings
resolvers       | methods | resolving, method 'generators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var'
resolvers       | expansions | scanning path '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var', branch '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var'
resolvers       | expansions | 76 files found on 17 directories with 1 uppercase remappings
resolvers       | methods | resolving, method 'generators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local'
resolvers       | expansions | scanning path '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local', branch '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local'
resolvers       | expansions | 1 files found on 0 directories with 1 uppercase remappings
resolvers       | methods | resolving, method 'generators', how 'uri', handler 'file', argument '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf'
resolvers       | expansions | scanning path '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf', branch '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf'
resolvers       | globbing | confusing filename, name: 'custMatTransform.py', lower: 'custmattransform.py', already: 'CustMatTransform.py'
resolvers       | globbing | confusing filename, name: 'setCustomAnchor.py', lower: 'setcustomanchor.py', already: 'SetCustomAnchor.py'
resolvers       | globbing | confusing filename, name: 'widg_addLabel.py', lower: 'widg_addlabel.py', already: 'Widg_addLabel.py'
resolvers       | globbing | confusing filename, name: 'widg_addPolyOpt.py', lower: 'widg_addpolyopt.py', already: 'Widg_addPolyOpt.py'
resolvers       | globbing | confusing filename, name: 'widg_editBezier.py', lower: 'widg_editbezier.py', already: 'Widg_editBezier.py'
resolvers       | expansions | 27938 files found on 2438 directories with 3621 uppercase remappings
resolvers       | resolving |
resolvers       | resolving | saving tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config'
resolvers       | caches | hashing tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config', hash '3b2575f069016ddeaabc9383b17339f2'
resolvers       | caches | hashing tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf/web2c/texmfcnf.lua', hash '1dbe71212a391f836718d0dfc155f8d1'
resolvers       | caching | preparing 'files' for '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config'
resolvers       | caching | category 'files', cachename '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-config' saved in '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/3b2575f069016ddeaabc9383b17339f2.lua'
system          | lua | compiling '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/3b2575f069016ddeaabc9383b17339f2.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/3b2575f069016ddeaabc9383b17339f2.luc'
system          | lua | dumping '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/3b2575f069016ddeaabc9383b17339f2.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/3b2575f069016ddeaabc9383b17339f2.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/3b2575f069016ddeaabc9383b17339f2.luc'
resolvers       | resolving | saving tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var'
resolvers       | caches | hashing tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var', hash 'fa3932c55184ae5e300dece358aaf0e4'
resolvers       | caching | preparing 'files' for '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var'
resolvers       | caching | category 'files', cachename '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var' saved in '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/fa3932c55184ae5e300dece358aaf0e4.lua'
system          | lua | compiling '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/fa3932c55184ae5e300dece358aaf0e4.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/fa3932c55184ae5e300dece358aaf0e4.luc'
system          | lua | dumping '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/fa3932c55184ae5e300dece358aaf0e4.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/fa3932c55184ae5e300dece358aaf0e4.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/fa3932c55184ae5e300dece358aaf0e4.luc'
resolvers       | resolving | saving tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local'
resolvers       | caches | hashing tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local', hash '1930a27f3a8ec5f390f25bb2e7b72c7f'
resolvers       | caching | preparing 'files' for '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local'
resolvers       | caching | category 'files', cachename '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-local' saved in '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/1930a27f3a8ec5f390f25bb2e7b72c7f.lua'
system          | lua | compiling '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/1930a27f3a8ec5f390f25bb2e7b72c7f.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/1930a27f3a8ec5f390f25bb2e7b72c7f.luc'
system          | lua | dumping '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/1930a27f3a8ec5f390f25bb2e7b72c7f.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/1930a27f3a8ec5f390f25bb2e7b72c7f.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/1930a27f3a8ec5f390f25bb2e7b72c7f.luc'
resolvers       | resolving | saving tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf'
resolvers       | caches | hashing tree '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf', hash '28a03cdd14c63e5c76566ae30b8a381b'
resolvers       | caching | preparing 'files' for '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf'
resolvers       | caching | category 'files', cachename '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf' saved in '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/28a03cdd14c63e5c76566ae30b8a381b.lua'
system          | lua | compiling '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/28a03cdd14c63e5c76566ae30b8a381b.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/28a03cdd14c63e5c76566ae30b8a381b.luc'
system          | lua | dumping '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/28a03cdd14c63e5c76566ae30b8a381b.lua' into '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/28a03cdd14c63e5c76566ae30b8a381b.luc' stripped
resolvers       | caching | 'files' compiled to '/nix/store/n7nrzyzsyb1l7qzna5f4pl3hmj3qr603-texlive-combined-2021/share/texmf-var/luatex-cache/context/1dbe71212a391f836718d0dfc155f8d1/trees/28a03cdd14c63e5c76566ae30b8a381b.luc'
mtxrun          |
mtxrun          | elapsed lua time: 0.227 seconds
error: 1 dependencies of derivation '/nix/store/rhd20m54ijhznli6q0skb7pggh0zffw5-xyce-7.4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gcz6hsfqa4ij9abhmb5v5afgwy3xjkll-xyce-7.4.0.drv' failed to build
error: build of '/nix/store/gcz6hsfqa4ij9abhmb5v5afgwy3xjkll-xyce-7.4.0.drv', '/nix/store/iww79xv9ibakksq2r4iijdl1c960j73q-trilinos-12.12.1.drv', '/nix/store/rhd20m54ijhznli6q0skb7pggh0zffw5-xyce-7.4.0.drv' failed
```
