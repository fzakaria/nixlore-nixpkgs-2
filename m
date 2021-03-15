From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.25 -> 1.19.27
Date: Mon, 15 Mar 2021 16:33:54 +0000
Message-ID: <116426.c799562590@nixpkgs.nixlore.dev>
In-Reply-To: <116426@nixpkgs.nixlore.dev>
References: <116426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116426#issuecomment-799562590
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116426` at 26d3df99 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.cartopy
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.cartopy
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  2 packages failed to build (new failures):

- python38Packages.gradient <https://gist.github.com/d5a1d9a2987ac8cec20946ee8e86c2ac>
- python38Packages.slack-sdk <https://gist.github.com/1e63c9975da2254ce7c3fbee56bbdef1>

  3 packages skipped due to time constraints:

- python38Packages.tensorboardx
- python39Packages.tensorboardx
- tts

  117 packages built successfully:

- aws-adfs <https://gist.github.com/1b9348244aba4741439fee4d716e37ff> (python38Packages.aws-adfs)
- aws-google-auth <https://gist.github.com/4f2655c05456afbe8f40bb5985b58775>
- aws-mfa <https://gist.github.com/cafe09b25c4543313bc8c022f85a25e4>
- aws-sam-cli <https://gist.github.com/ed6fbf146dc0e4ca70f7cc7d6babbf56>
- awscli <https://gist.github.com/fba18c3e3d4972f55de03a586c08136b>
- awslogs <https://gist.github.com/042afb5df9c357a9bf7c44e59aa6568e>
- barman <https://gist.github.com/81f8f9b2ae08d351b270de365ff2f483>
- bash-my-aws <https://gist.github.com/b71216d17206ff4f97fd3f09500e8fde>
- buildbot <https://gist.github.com/fe108f36419c372b725a256cba591f5c> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/509beac496ff87c2dccbd7ea3b9f60b7> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/b153a1f4bf320e492697605d65284279> (python38Packages.buildbot-ui)
- certbot-full
- checkov <https://gist.github.com/6017d6050cf56be6af88eee56c634f3a>
- cloud-custodian <https://gist.github.com/2656913085552c64749842400fd61d4b>
- credstash <https://gist.github.com/ea3f8b891acb66eab66b86d4fae74951> (python38Packages.credstash)
- deja-dup <https://gist.github.com/41d92884de10bf00a7571f9e77488153>
- duplicity <https://gist.github.com/50e523a872e85b8173cdbba79304e615>
- duply <https://gist.github.com/3083d969b2fdeb98acbbce370b4644dd>
- dvc-with-remotes <https://gist.github.com/ec1a302efef7809dfbd412526aa7a4cb>
- elasticsearch-curator <https://gist.github.com/818a4166c875da3f214c8b7f16775b61>
- git-remote-codecommit <https://gist.github.com/41f061d87e40b32877aedcf932ba78ca>
- home-assistant
- iceshelf <https://gist.github.com/a468e24a577740bf0a98336fd455922c>
- lexicon <https://gist.github.com/a97b6576580ed46fa7bad6f05cf99745>
- luigi <https://gist.github.com/ac478cdf55399ef2d6014005fad2fe34>
- mapproxy <https://gist.github.com/8160d6dccadb76adbec532a6b8e6c244>
- nixops <https://gist.github.com/c1d485e68f00e09c264ea709a6368992>
- python38Packages.aiobotocore <https://gist.github.com/7e4698d2c3829e316a17635c59cf6727>
- python38Packages.aws-sam-translator <https://gist.github.com/6f42a9fbc30a3f8090cf9c7c8fbf9443>
- python38Packages.aws-xray-sdk <https://gist.github.com/e83a23906d9803d7e55f66ddfc0b6827>
- python38Packages.boto3 <https://gist.github.com/43e56a09c9418e242362efb41cbfeb53>
- python38Packages.botocore <https://gist.github.com/d785ed1c629107e6dd0b23bedd1d4a27>
- python38Packages.celery <https://gist.github.com/969dda3b91477a31e8c9cd64f99c9c26>
- python38Packages.certbot-dns-route53 <https://gist.github.com/4c8375c2980ef18d21b8e33d4a73b962>
- python38Packages.cfn-lint <https://gist.github.com/b50fa8fdfd90e6025869d60a3886f058>
- python38Packages.chalice <https://gist.github.com/9533602c67584c54d9715a0f384296af>
- python38Packages.django-anymail <https://gist.github.com/328812acda013680a67ced13a7cae9f8>
- python38Packages.django-raster <https://gist.github.com/a9db774c2903080ceb53ca9f82b764f6>
- python38Packages.djmail <https://gist.github.com/21685f60ddc1fbe3265c87ebf63078cd>
- python38Packages.ec2instanceconnectcli <https://gist.github.com/b4459111cc4fed5e64f9e1b4cc0076db>
- python38Packages.fiona <https://gist.github.com/ea566ac3a7ba812e10456830aee3e9dc>
- python38Packages.flowlogs_reader <https://gist.github.com/5d8f7ef884526c1a511e6755e2569df2>
- python38Packages.fs-s3fs <https://gist.github.com/44936c79b872243e79624e4bd0bd84d6>
- python38Packages.gensim <https://gist.github.com/09723fb90610de90a06383d6689e4e44>
- python38Packages.hass-nabucasa <https://gist.github.com/a542ceb3447bc9130689429470dc57cb>
- python38Packages.kombu <https://gist.github.com/d99e96bbbf7beb053926dbfbe0faeaf3>
- python38Packages.labelbox <https://gist.github.com/1cb3bec047d4da859d7eb2f32cfd61dc>
- python38Packages.mapbox <https://gist.github.com/3f7458886d191894dd20d98369dcfa5c>
- python38Packages.moto <https://gist.github.com/99cd47f5255a49a9d3f7dc5329e79155>
- python38Packages.pycognito <https://gist.github.com/4b2b433c1ad2882968185d1cb2b52c52>
- python38Packages.pynamodb <https://gist.github.com/9cd79e4f3bb933052b4c8f403b04174e>
- python38Packages.rasterio <https://gist.github.com/33f5f9658b05692a64692d2719d3f1ab>
- python38Packages.s3fs <https://gist.github.com/12038a70d04e018a3c6440d6406df996>
- python38Packages.s3transfer <https://gist.github.com/38b8bbf368423542afa0d498fe2eb1ab>
- python38Packages.sagemaker <https://gist.github.com/e0717b7a094c017c8f812a62b12057cf>
- python38Packages.sapi-python-client <https://gist.github.com/7cc41901f1c04678d8036bdb61def177>
- python38Packages.scrapy <https://gist.github.com/d5046e3535a2228ecc38244f60457e7b>
- python38Packages.scrapy-deltafetch <https://gist.github.com/bbba814510f904d21d272c00f7bb0b15>
- python38Packages.scrapy-fake-useragent <https://gist.github.com/75030c4755abeb28bb866f33e72a195b>
- python38Packages.scrapy-splash <https://gist.github.com/cd782b0f801c89a4d29d6caf9e0a4a3c>
- python38Packages.serverlessrepo <https://gist.github.com/604af1c2727d1cf6d7bd74884803f56e>
- python38Packages.slicedimage <https://gist.github.com/b70efbd27bbe853d7d9e68f84a646e0f>
- python38Packages.smart_open <https://gist.github.com/7f58182d31e6472222e80709f9581190>
- python38Packages.snowflake-connector-python <https://gist.github.com/99ebb8f17c17dedab4bd83c43238040c>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/8154e058d560b376e15211cd2d9ac0a7>
- python38Packages.warrant <https://gist.github.com/e67c9fbc5c1cc426b6abd3ab5b84ecf3>
- python39Packages.aiobotocore <https://gist.github.com/25a387bf82010e5db1958dfc2a538f42>
- python39Packages.aws-adfs <https://gist.github.com/c6c96caf5b9d9f9133a27760eb444164>
- python39Packages.aws-sam-translator <https://gist.github.com/807fbca11e12ee4bd1cfb89d82eacb92>
- python39Packages.aws-xray-sdk <https://gist.github.com/9973364602773df351d832126bb7d9ca>
- python39Packages.boto3 <https://gist.github.com/bdc9c387e671e9534ed78b98980eb9c1>
- python39Packages.botocore <https://gist.github.com/e763f3a08825a62e86538ee059040c5c>
- python39Packages.celery <https://gist.github.com/28e2a07689b755fdb639d6758fdd30c9>
- python39Packages.certbot-dns-route53 <https://gist.github.com/f0bfec0d0f861e689a11ab57ae505c07>
- python39Packages.cfn-lint <https://gist.github.com/528ad39b6dc6ea91c63fa661104871c0>
- python39Packages.chalice <https://gist.github.com/a4673ae71969d85edaa8a18139f0b0b0>
- python39Packages.credstash <https://gist.github.com/1fdff8656d12905d00abb242418da9cf>
- python39Packages.django-anymail <https://gist.github.com/fd3c8fba6252739ce9e1733367f63a78>
- python39Packages.django-raster <https://gist.github.com/7893289c4966fbd88c3cc664c4cfef4e>
- python39Packages.djmail <https://gist.github.com/da6fa9eca8a1ff35e5b7663f486c5d50>
- python39Packages.ec2instanceconnectcli <https://gist.github.com/326bf6a77b775dde9d51cd9d8649b04d>
- python39Packages.fiona <https://gist.github.com/c2dfe2c03e9f02f9bacf64db45ec53c1>
- python39Packages.flowlogs_reader <https://gist.github.com/1f56f06c541933b5495473d7f105bc46>
- python39Packages.fs-s3fs <https://gist.github.com/42f138390d0bb979f1f8cc4a61a3fb43>
- python39Packages.hass-nabucasa <https://gist.github.com/05ac87e7f34029dac533a3f9b30a9b13>
- python39Packages.kombu <https://gist.github.com/00afe471cde5a3c598e0dca616ecc2ca>
- python39Packages.mapbox <https://gist.github.com/8fef26992c7d1f87de425dbb8cba30db>
- python39Packages.moto <https://gist.github.com/98396f3d4b5a25dfd2c733fecb11a6f6>
- python39Packages.pycognito <https://gist.github.com/709a56581d72eed0adf45ec4615d33b4>
- python39Packages.pynamodb <https://gist.github.com/6cbead0d5e37060af015de97f8623a3c>
- python39Packages.rasterio <https://gist.github.com/e46a34859216e12969bdd41a97f485d2>
- python39Packages.s3fs <https://gist.github.com/a6ddbf45bddf0319bb34afb40d8b61b4>
- python39Packages.s3transfer <https://gist.github.com/01046bf6229832ca1fdff8c96fe1267e>
- python39Packages.sagemaker <https://gist.github.com/e7f1014e9aa0c114c19e1c4b4f9c8c65>
- python39Packages.sapi-python-client <https://gist.github.com/5b24335ba97161e55cafc99e82fde697>
- python39Packages.scrapy <https://gist.github.com/68f3abd75a223698837d338654857835>
- python39Packages.scrapy-deltafetch <https://gist.github.com/586153a71347033b0ece38375a666f38>
- python39Packages.scrapy-fake-useragent <https://gist.github.com/e5aef097029b736b9e8a27a7a7f7733c>
- python39Packages.scrapy-splash <https://gist.github.com/5b14e7251cda258e99b77aa6250a9c1e>
- python39Packages.serverlessrepo <https://gist.github.com/a74047b11a3ca672d2a2281130fa51ef>
- python39Packages.slack-sdk <https://gist.github.com/aee7177d577a5d241d9ace09cdbc4d28>
- python39Packages.slicedimage <https://gist.github.com/2c9eba52f952bde0839d85dc3b400fbb>
- python39Packages.warrant <https://gist.github.com/7f5188abb901d761f54cd300f60d8329>
- s3bro <https://gist.github.com/66e2929a6025d8fe75021aa7e035bd7e>
- s4cmd <https://gist.github.com/014c1981ec3371317acfa761d2ee92c8>
- sourcehut.buildsrht <https://gist.github.com/7e432de2a7c5408d3750a2dbc9b66b6d>
- sourcehut.dispatchsrht <https://gist.github.com/48f5aa8b7a22aaf2572531229bb95437>
- sourcehut.gitsrht <https://gist.github.com/35b55c21ad8cf3dcfc44cd10ae67a3e6>
- sourcehut.hgsrht <https://gist.github.com/a665beacdaa90d9beada7592bafc42b9>
- sourcehut.hubsrht <https://gist.github.com/fa597114e027c01b2b1caa14868f1f00>
- sourcehut.listssrht <https://gist.github.com/b475de2653b02a85929ec204ce2ef731>
- sourcehut.mansrht <https://gist.github.com/d87e823cc21ceb07bb533ed0e411abb2>
- sourcehut.metasrht <https://gist.github.com/d5e5d05851c965e93bdc7075435423a2>
- sourcehut.pastesrht <https://gist.github.com/3e892bc530ae05ca9c8455f08a60d722>
- sourcehut.todosrht <https://gist.github.com/a7ab3e34255cf1088da151bb27fead84>
- ssm-session-manager-plugin <https://gist.github.com/10ef7953d40395bd94ac6321c389b45c>
- streamlit <https://gist.github.com/f5742a56896a359033a663287244f19c>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/boto3/default.nix:38:3:
```
   |
38 |   meta = {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/botocore/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
