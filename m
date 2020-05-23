From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unstable nixpkgs.php install error "error: this derivation has bad 'meta.outputsToInstall'"
Date: Sat, 23 May 2020 21:33:43 +0000
Message-ID: <88690.c633143409@nixpkgs.nixlore.dev>
In-Reply-To: <88690@nixpkgs.nixlore.dev>
References: <88690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88690#issuecomment-633143409
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how to check the nixpkgs version for the first instance. But for the docker image in question it's:
nixos/nix@sha256:399eb8b7faf90fd010674da906366bbb2391f04577c0365a4d7d9300678e84c1

For the nixos machine the output of:
```
nix-env -q | cat
anki-2.1.15
arion-0.1.0.0
audio-recorder-2.1.3
bhoogle-0.1.3.5
bridge-utils-1.5
brittany-0.12.0.0
circleci-cli-0.1.2569
composer-robmorgan-phinx
composer-svanderburg-composer2nix
consul-1.6.0
cpulimit-2.6
enpass-6.0.1.239
envsubst-1.1.0
extundelete-0.2.4
fast-tags-1.5.0
filezilla-3.44.2
gftp-2.0.19
gImageReader-3.3.1
gimp-2.10.14
gitchapter-0.1.0.0
gnumake-4.2.1
gthumb-3.8.2
guvcview-2.0.6
HaskellNixCabalStarter-0.1.0.0
htop-2.2.0
interactiveghci-0.1.0.0
iptables-1.8.3
jl-0.0.5
k9s-0.7.13
kind-0.5.1
kubectx-0.7.1
Monadoro-0.2.1.5
moreutils-0.63
neofetch-6.1.0
nix-deploy-1.0.4
nix-serve-0.2-e4675e3
nixos-shell
onboard-1.4.1
openapi-generator-cli-4.1.0
pandoc-2.7.3
php-7.3.11
pkg-config-0.29.2
pypi2nix-1.8.1
python3-3.9.0a3
siege-4.0.4
sshuttle-0.78.5
stress-ng-0.10.02
supertuxkart-1.0
sysbench-1.0.17
sysfsutils-2.1.0
terraform-0.12.8
tig-2.4.1
tmuxp-1.5.3
travis-1.8.10
tunctl-1.5
vimplugin-spacevim-2018-03-29
vimplugin-youcompleteme-2019-08-10
wireguard-tools-1.0.20200206
woeusb-3.3.0
xev-1.2.3
xhost-1.0.8
ycmd-2018-09-20
youtube-dl-2020.01.24
yq-2.8.1
zoom-us-3.5.330166.1202
```

For the docker container:
```
cb84c4b79d05:/# nix-env -q | cat
nix-2.3.4
nss-cacert-3.49.2
```
