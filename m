From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 15 Oct 2021 19:20:24 +0000
Message-ID: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR is ready for review.

--

Removes all **broken** Python 2 packages.
114 of 265. 43% of packages broken.

If something important breaks, we can always restore it. :-)

List of [broken](https://gist.github.com/superherointj/e479e2b3333273b629217444969f6da8) packages
```
appleseed
arrow
ase
bitbucket_api
bitbucket-cli
blivet
browsermob-proxy
cairocffi
cairosvg
cherrypi
cliapp
cmdtest
coilmq
construct
django_evolution
docker-py
dulwich
flask
flask_ldap_login
flit
flit-core
fontforge
gdcm
geant4
google-api-python-client
gdrivefs
hg-git
hgsvn
imagecodecs-lite
imbalanced-learn
ipykernel
ipython
jsonrpclib
jupyter_client
jupyter_console
koji
kicad
larch
Lasagne
ldaptor
libcloud
libgpiod
libvirt 
lirc
lpod
lsi
mapsplotlib
marionette-harness
marionette_driver
matplotlib
mercurial
meson
mlt
moinmoin
monosat
mozprofile
mozrunner
mozsvc
mwlib
mwlib-rl
nbformat
nevow
nixpart0
nixpart
notebook
nxt-python
openwrt-luci-rpc
pandas
#pillow <- Delayed removal
postorius
praw
privacyidea-ldap-proxy
pycangjie
pycarddav
pyexiv2
pykickstart
python-otr
pythonIRClib
pythonmagick
pyutil
qserve
remotecv
rivet
robotframework-ride
runsnakerun
rpm
rpkg
scikit-learn
scipy
seaborn
serversyncstorage
sequoia
sipsimple
smartdc
snug
sphinx
squaremap
subliminal
suds
tarman
thumbor
tokenizers
tokenize-rt
tokenserver
ttystatus
wptserve
werkzeug
wxPython
wxPython30 <- Removal delayed
vcrpy
xenomapper
yt
zeek
zbase32
zfec
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/141794
base-commit: b2e576d359b1fa13c45f609604215a939cec2acd
