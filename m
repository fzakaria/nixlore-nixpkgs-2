From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinned a few packages that relied on pyjwt1
Date: Tue, 18 May 2021 02:05:56 +0000
Message-ID: <123430.c842768697@nixpkgs.nixlore.dev>
In-Reply-To: <123430@nixpkgs.nixlore.dev>
References: <123430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123430#issuecomment-842768697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123430` at 6ddee8aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pywick
- python38Packages.rl-coach
- python38Packages.shap
- python38Packages.skorch
- python38Packages.tensorflow-probability
- ...

  6 packages failed to build:

- home-assistant <https://gist.github.com/69afacf4cd5bc147581b6eabea5903a4>
- python38Packages.kubernetes <https://gist.github.com/0a1fbc6cdb564e5ddc11b3425b58132e>
- python38Packages.oauthenticator <https://gist.github.com/5592977bbf6b3639f35e94ed9d767967>
- python39Packages.kubernetes <https://gist.github.com/ede850c74fcbd66a0ea8cb7a73c04132>
- python39Packages.oauthenticator <https://gist.github.com/7a4227891987cfafe3fd2cf940694f30>
- python39Packages.vdirsyncer <https://gist.github.com/d7eafa3f0f60e2c80235823eefe7de64>

  300 packages skipped due to time constraints:

- appdaemon
- azure-cli
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- devpi-client
- dvc-with-remotes
- ...

  81 packages built successfully:

- apprise (python38Packages.apprise)
- beets
- cloud-init
- gphotos-sync
- pleroma-bot
- python38Packages.atlassian-python-api
- python38Packages.batchspawner
- python38Packages.discogs_client
- python38Packages.django-allauth
- python38Packages.django-oauth-toolkit
- python38Packages.dockerspawner
- python38Packages.exchangelib
- python38Packages.fitbit
- python38Packages.flickrapi
- python38Packages.google-auth-oauthlib
- python38Packages.homeconnect
- python38Packages.jira
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.msrest
- python38Packages.mwclient
- python38Packages.mwoauth
- python38Packages.oauthlib
- python38Packages.ondilo
- python38Packages.pyatmo
- python38Packages.pybotvac
- python38Packages.pymfy
- python38Packages.pysmappee
- python38Packages.pysnow
- python38Packages.python-smarttub
- python38Packages.python-twitter
- python38Packages.pyvicare
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.tellduslive
- python38Packages.tweepy
- python38Packages.twilio
- python38Packages.twitterapi
- vdirsyncer (python38Packages.vdirsyncer)
- python39Packages.apprise
- python39Packages.atlassian-python-api
- python39Packages.batchspawner
- python39Packages.discogs_client
- python39Packages.django-allauth
- python39Packages.django-oauth-toolkit
- python39Packages.dockerspawner
- python39Packages.exchangelib
- python39Packages.fitbit
- python39Packages.flickrapi
- python39Packages.google-auth-oauthlib
- python39Packages.homeconnect
- python39Packages.jira
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.msrest
- python39Packages.mwclient
- python39Packages.mwoauth
- python39Packages.oauthlib
- python39Packages.ondilo
- python39Packages.pyatmo
- python39Packages.pybotvac
- python39Packages.pymfy
- python39Packages.pysmappee
- python39Packages.pysnow
- python39Packages.python-smarttub
- python39Packages.python-twitter
- python39Packages.pyvicare
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.tellduslive
- python39Packages.tweepy
- python39Packages.twilio
- python39Packages.twitterapi

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/twilio/default.nix:44:5:
```
   |
44 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123430` at 6ddee8aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.pytorchWithCuda
- python38Packages.pywick
- python38Packages.rl-coach
- python38Packages.shap
- ...

  186 packages failed to build:

- appdaemon <https://gist.github.com/5341e434e7a9e075d20efc9120293f7f>
- home-assistant
- patroni <https://gist.github.com/501370cec308db7c2246b1f7706d50ee>
- python38Packages.azure-batch <https://gist.github.com/9d6e0983372e7a5c6bc4f3104e782fae>
- python38Packages.azure-eventgrid <https://gist.github.com/028b18cab59fb1e68d156a2020ddd464>
- python38Packages.azure-graphrbac <https://gist.github.com/96f7fd22dce43e5cd8db086a2ce8d445>
- python38Packages.azure-identity <https://gist.github.com/a670f8c683452b1533b998f281db3159>
- python38Packages.azure-keyvault <https://gist.github.com/5adcbee9987e7a2ca386d841bb2a4634>
- python38Packages.azure-keyvault-certificates <https://gist.github.com/23d331ce1098389e74802dce73ea721c>
- python38Packages.azure-mgmt-advisor <https://gist.github.com/39f2eed7c0a28bd793ac02a3bc9e69cc>
- python38Packages.azure-mgmt-apimanagement <https://gist.github.com/42a077a4db2d693641f17a22abbf79df>
- python38Packages.azure-mgmt-appconfiguration <https://gist.github.com/f3b840d8bfaded2dd4c348f2cc4dafd5>
- python38Packages.azure-mgmt-applicationinsights <https://gist.github.com/4ff1ee7a949a57d7a83a459a05d983a2>
- python38Packages.azure-mgmt-authorization <https://gist.github.com/5636a2bbcd6ac61edb52a613fedcf137>
- python38Packages.azure-mgmt-batch <https://gist.github.com/c919d7970fdebbc60f3703d2ac113b07>
- python38Packages.azure-mgmt-batchai <https://gist.github.com/99a9fbef5a19b47af06a01e665aafb12>
- python38Packages.azure-mgmt-billing <https://gist.github.com/46f95344935480386e986cdfeba95a4c>
- python38Packages.azure-mgmt-botservice <https://gist.github.com/afdc52d7ac7a5b708bc94beec7598d3d>
- python38Packages.azure-mgmt-cdn <https://gist.github.com/12f253596d403316e0e6449cd0c8ba2f>
- python38Packages.azure-mgmt-cognitiveservices <https://gist.github.com/057910577f4ea1cbc8184a41cbd13c0b>
- python38Packages.azure-mgmt-commerce <https://gist.github.com/442e52b1a79121a904f1c736a6d558ed>
- python38Packages.azure-mgmt-common <https://gist.github.com/7f9b311d9c2ffd4e6113421715fa6b1b>
- python38Packages.azure-mgmt-compute <https://gist.github.com/8ad8d3e8ef5f41b73c6345781e3725e3>
- python38Packages.azure-mgmt-consumption <https://gist.github.com/6df5b195931bfa3e0789bfa01daf290c>
- python38Packages.azure-mgmt-containerinstance <https://gist.github.com/b887999b7c79346567a1d216060824d4>
- python38Packages.azure-mgmt-containerregistry <https://gist.github.com/dc4e2c1f5362848ef2310f61ec3a0ba9>
- python38Packages.azure-mgmt-containerservice <https://gist.github.com/b400f8be7ef19c62422edf64fd8e2ab4>
- python38Packages.azure-mgmt-cosmosdb <https://gist.github.com/f23e589e535cc36396b3e8cfba76875a>
- python38Packages.azure-mgmt-databoxedge <https://gist.github.com/437298d7f812ac32cfbc393a11acff85>
- python38Packages.azure-mgmt-datafactory <https://gist.github.com/d7715809f7963f9d82ceaa50165d666b>
- python38Packages.azure-mgmt-datalake-analytics <https://gist.github.com/2dd0077a575422005d9c2a5ec3845570>
- python38Packages.azure-mgmt-datalake-store <https://gist.github.com/6a17d6e1aa00db039dbb93c4a559c06f>
- python38Packages.azure-mgmt-datamigration <https://gist.github.com/dc9082844567ab906436e2c59af282fc>
- python38Packages.azure-mgmt-deploymentmanager <https://gist.github.com/c6cd8941dcf686ca42d89ae2cbb2bc66>
- python38Packages.azure-mgmt-devspaces <https://gist.github.com/9566eb21afaf9705671945ac0a66f54a>
- python38Packages.azure-mgmt-devtestlabs <https://gist.github.com/3ddea08cdde243b3cdb902ca730e8fdd>
- python38Packages.azure-mgmt-dns <https://gist.github.com/26c422bf3c6f279c73f4f83b775bc49a>
- python38Packages.azure-mgmt-eventgrid <https://gist.github.com/e157d9ba9700dc682f4d506cf75e2b18>
- python38Packages.azure-mgmt-eventhub <https://gist.github.com/15daa17a72127d46bbacdd9300b22394>
- python38Packages.azure-mgmt-hanaonazure <https://gist.github.com/82daa3c71f9e9a101edd29f19266ff8b>
- python38Packages.azure-mgmt-hdinsight <https://gist.github.com/ae1f75bd61c6067853b5084ef6da3a65>
- python38Packages.azure-mgmt-imagebuilder <https://gist.github.com/3e12a43c274cb8a25b7d6ca2b1c4cd4b>
- python38Packages.azure-mgmt-iotcentral <https://gist.github.com/b12641dcfab2214d1dfe005ea6a1f0a7>
- python38Packages.azure-mgmt-iothub <https://gist.github.com/fd388fc8c8617be1d833e0a3e4213802>
- python38Packages.azure-mgmt-iothubprovisioningservices <https://gist.github.com/65711f9de506af652feb3160cd7ac5da>
- python38Packages.azure-mgmt-keyvault <https://gist.github.com/18f1cb207b21db9499af06c413647170>
- python38Packages.azure-mgmt-kusto <https://gist.github.com/2084cd5146e959952495193c6c6d1cfa>
- python38Packages.azure-mgmt-loganalytics <https://gist.github.com/b3101f25f6477a5492964f73d62e4521>
- python38Packages.azure-mgmt-logic <https://gist.github.com/05df27ef29270837cac586728dc4da15>
- python38Packages.azure-mgmt-machinelearningcompute <https://gist.github.com/8db6da2e8f88f555631c26697b312fbf>
- python38Packages.azure-mgmt-managedservices <https://gist.github.com/5c89197c38bccd36122eebfdb48ccc1c>
- python38Packages.azure-mgmt-managementgroups <https://gist.github.com/15766b08792388ba109c813f8a999407>
- python38Packages.azure-mgmt-managementpartner <https://gist.github.com/1020d301259a848c5edf4820a5f6310d>
- python38Packages.azure-mgmt-maps <https://gist.github.com/c94410c54c29f2e46b1b16a5bd62e1cc>
- python38Packages.azure-mgmt-marketplaceordering <https://gist.github.com/131118c786250fbb1ba40ee6b5085a3c>
- python38Packages.azure-mgmt-media <https://gist.github.com/4e9a90037ecc7d5f157da9367482de4c>
- python38Packages.azure-mgmt-monitor <https://gist.github.com/7e18c9e35aaf83017e1d6afada653f27>
- python38Packages.azure-mgmt-msi <https://gist.github.com/3b1d286524ce51a39e3eafaf472f0da1>
- python38Packages.azure-mgmt-netapp <https://gist.github.com/7997a2cd6895dd89be7f2f873e2dfd5c>
- python38Packages.azure-mgmt-network <https://gist.github.com/80845c7824ff6ab0a3eef1d5a224d8b9>
- python38Packages.azure-mgmt-notificationhubs <https://gist.github.com/38763ebc872291ebcec94cf06316b859>
- python38Packages.azure-mgmt-policyinsights <https://gist.github.com/7da4e058693601766287e22ed4a89029>
- python38Packages.azure-mgmt-powerbiembedded <https://gist.github.com/b147b1cbd767d2b35e785045a71ad6af>
- python38Packages.azure-mgmt-privatedns <https://gist.github.com/275befc36467338fdb88e4cef702978c>
- python38Packages.azure-mgmt-rdbms <https://gist.github.com/6e9749e58c2f42dfd0bb4bc8f7675381>
- python38Packages.azure-mgmt-recoveryservices <https://gist.github.com/82d05d3a6303b542d5973163c42e8b00>
- python38Packages.azure-mgmt-recoveryservicesbackup <https://gist.github.com/4bdbe03ebcc973cd296dbe1ede809f8c>
- python38Packages.azure-mgmt-redhatopenshift <https://gist.github.com/bc355a20f4302b2a0616627e832b615a>
- python38Packages.azure-mgmt-redis <https://gist.github.com/1e722be93f28e4006f2a73fc10425ad0>
- python38Packages.azure-mgmt-relay <https://gist.github.com/932115035e2097297ed2f02d8b17138c>
- python38Packages.azure-mgmt-reservations <https://gist.github.com/511877b4180621146564eeb021741e9a>
- python38Packages.azure-mgmt-resource <https://gist.github.com/d264d4a791ff8f8ff24c6f072cfc869b>
- python38Packages.azure-mgmt-scheduler <https://gist.github.com/e85bd12716c1ab209e986f8a9f56f2cc>
- python38Packages.azure-mgmt-search <https://gist.github.com/f77f22ab84c74362c65b58175d61a32a>
- python38Packages.azure-mgmt-security <https://gist.github.com/f2b3a72559e093af8212140104ad3635>
- python38Packages.azure-mgmt-servicebus <https://gist.github.com/1d79547227196d383afc5364c9860383>
- python38Packages.azure-mgmt-servicefabric <https://gist.github.com/ca41b7c8b9bdf8e79d2377b2a721bd5b>
- python38Packages.azure-mgmt-servicefabricmanagedclusters <https://gist.github.com/09f9bb03a2eaf8b02faa4e7d6c7982bd>
- python38Packages.azure-mgmt-signalr <https://gist.github.com/7c77cca2f90a81bc6b80f3eb01469318>
- python38Packages.azure-mgmt-sql <https://gist.github.com/b5c35da8cd97ea09efc1e8897db409ea>
- python38Packages.azure-mgmt-sqlvirtualmachine <https://gist.github.com/2c1f56706c63736aacb49c0db54d173b>
- python38Packages.azure-mgmt-storage <https://gist.github.com/7ac538a17e1a83b922b1b514920d446a>
- python38Packages.azure-mgmt-subscription <https://gist.github.com/a462e3eb338040b6b276f229ad7e5214>
- python38Packages.azure-mgmt-synapse <https://gist.github.com/c7a5ee655424fed97e171f8a0fc5dbbd>
- python38Packages.azure-mgmt-trafficmanager <https://gist.github.com/9b6981466be911547e3d598206ea84c6>
- python38Packages.azure-mgmt-web <https://gist.github.com/2c4721d30ec35931a8d163a1e7813145>
- python38Packages.azure-multiapi-storage <https://gist.github.com/a3e0e236e8a200f8eebf5cca2b00f851>
- python38Packages.azure-servicebus <https://gist.github.com/5ed0fe07332fe90ccdbdcdbd08ecc01f>
- python38Packages.kubernetes <https://gist.github.com/1b40a69770f3a6c0544936b7a2e2164c>
- python38Packages.msrestazure <https://gist.github.com/e2db9862ca2e3e95f45f98579d5e3edd>
- python38Packages.oauthenticator <https://gist.github.com/584aa01ee5de2ed7e439dab0a273f005>
- python38Packages.openshift <https://gist.github.com/d340e8369714d9872070b595c8719a12>
- python38Packages.snowflake-connector-python <https://gist.github.com/77fb0d9cffa57bb132ad167894f906fa>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/d8ef6f85938dbdda00757c988d6c9786>
- python39Packages.azure-batch <https://gist.github.com/a19dced6f411614f002a09984aa0de9c>
- python39Packages.azure-eventgrid <https://gist.github.com/830496c58f46c83deeba67575096583c>
- python39Packages.azure-graphrbac <https://gist.github.com/963ae684a41273d1ee1e2e38026f5880>
- python39Packages.azure-identity <https://gist.github.com/fc865f832e6d8cd75ef28a77ff05dd8d>
- python39Packages.azure-keyvault <https://gist.github.com/1992775d61aa435c9c39bb6337acae71>
- python39Packages.azure-keyvault-certificates <https://gist.github.com/db92dfcf428911f771173a60cd015505>
- python39Packages.azure-mgmt-advisor <https://gist.github.com/a00902e9a76fda9ce4abc1afd9eec6d6>
- python39Packages.azure-mgmt-apimanagement <https://gist.github.com/d36a9d7ae70e0c7d44083bf1e9fe0738>
- python39Packages.azure-mgmt-appconfiguration <https://gist.github.com/76d7465eccfcb1052ebab01944651f39>
- python39Packages.azure-mgmt-applicationinsights <https://gist.github.com/8c1888d9454a99900a2be6dedab4a871>
- python39Packages.azure-mgmt-authorization <https://gist.github.com/096b0d1a38c98908cfe78406739b3ce4>
- python39Packages.azure-mgmt-batch <https://gist.github.com/afe057225409ba5975760c81b4ecca24>
- python39Packages.azure-mgmt-batchai <https://gist.github.com/dbf1a766e52e27255428e9dd35e9b506>
- python39Packages.azure-mgmt-billing <https://gist.github.com/3ef1f85b17124925683341acece16307>
- python39Packages.azure-mgmt-botservice <https://gist.github.com/5d143a308a69dfdf200841e618bd4bfa>
- python39Packages.azure-mgmt-cdn <https://gist.github.com/57d1c347457175a4d95e94838ab1bf82>
- python39Packages.azure-mgmt-cognitiveservices <https://gist.github.com/c5abfa8873c8ddc7d2fbea63c7e7386a>
- python39Packages.azure-mgmt-commerce <https://gist.github.com/c10174f12e506a9bbc5b9a47ec6b3c31>
- python39Packages.azure-mgmt-common <https://gist.github.com/c9f6714f6b30ae898d364eec946cf6ae>
- python39Packages.azure-mgmt-compute <https://gist.github.com/25051f4c681668bdb8a933d8e55de393>
- python39Packages.azure-mgmt-consumption <https://gist.github.com/77388a0e4386e0fa30e1d7f974dd8db1>
- python39Packages.azure-mgmt-containerinstance <https://gist.github.com/3f1ebffc5a5b2803ee22e86fb70dda61>
- python39Packages.azure-mgmt-containerregistry <https://gist.github.com/5b6db443a7aea38f0009137146dd7c15>
- python39Packages.azure-mgmt-containerservice <https://gist.github.com/162c56ec5f35e33031f2bd200f919250>
- python39Packages.azure-mgmt-cosmosdb <https://gist.github.com/5d003a125c7ac7a9f06d62dc29447336>
- python39Packages.azure-mgmt-databoxedge <https://gist.github.com/7973ab7325cd658c7452abcf920af3f2>
- python39Packages.azure-mgmt-datafactory <https://gist.github.com/8fdd2ac564b39840f04793b5be983b5b>
- python39Packages.azure-mgmt-datalake-analytics <https://gist.github.com/b04a5c5ec9bb7341512bef19d7f84cb9>
- python39Packages.azure-mgmt-datalake-store <https://gist.github.com/c40d8018a6650ff722873977f719a5cd>
- python39Packages.azure-mgmt-datamigration <https://gist.github.com/febbd17d1331f977a4829e8effc1b486>
- python39Packages.azure-mgmt-deploymentmanager <https://gist.github.com/af17c20fac3d379a614a35641826410a>
- python39Packages.azure-mgmt-devspaces <https://gist.github.com/1b2cad562c58502ff3a56ec069d96ccb>
- python39Packages.azure-mgmt-devtestlabs <https://gist.github.com/47df396790a34e8000b03350efcc8af7>
- python39Packages.azure-mgmt-dns <https://gist.github.com/4c9dee75b4e170eeefaa90678e635f32>
- python39Packages.azure-mgmt-eventgrid <https://gist.github.com/5cc6b5bedcecdfec2372122e5f0a1fc1>
- python39Packages.azure-mgmt-eventhub <https://gist.github.com/b439eb89daa35ba6d7b62f265c298a73>
- python39Packages.azure-mgmt-hanaonazure <https://gist.github.com/9e4541e130f612e4c18c415fa757c989>
- python39Packages.azure-mgmt-hdinsight <https://gist.github.com/83179fa1197cd633e9623e9a7ffd77df>
- python39Packages.azure-mgmt-imagebuilder <https://gist.github.com/d2fe03caa9b95721ec24afed63bc97ed>
- python39Packages.azure-mgmt-iotcentral <https://gist.github.com/f550caf0fa04adf74b31904d29a86fcf>
- python39Packages.azure-mgmt-iothub <https://gist.github.com/3f9c8098bb6b7ac149439731f1b4b2a3>
- python39Packages.azure-mgmt-iothubprovisioningservices <https://gist.github.com/333881613f2e02650b78707699fca4f0>
- python39Packages.azure-mgmt-keyvault <https://gist.github.com/282f46f1318540c5f4d55e2d1e880255>
- python39Packages.azure-mgmt-kusto <https://gist.github.com/c26808d2fb1e119604f88385743d17fe>
- python39Packages.azure-mgmt-loganalytics <https://gist.github.com/8f890c1f417b0b9c5560cb3d78c94a47>
- python39Packages.azure-mgmt-logic <https://gist.github.com/293d5425ccbe733d6e83404865f13de3>
- python39Packages.azure-mgmt-machinelearningcompute <https://gist.github.com/557abd73765ac21b2093c44d3e9a857e>
- python39Packages.azure-mgmt-managedservices <https://gist.github.com/551791d54eb85f08dcfd43803a0eddce>
- python39Packages.azure-mgmt-managementgroups <https://gist.github.com/d96788e34c265b9ca5e8fd22c287b2e8>
- python39Packages.azure-mgmt-managementpartner <https://gist.github.com/b564d9981854f48eb6b6249899c36dee>
- python39Packages.azure-mgmt-maps <https://gist.github.com/c144e9525ea99ef108ab9b5abf9e858a>
- python39Packages.azure-mgmt-marketplaceordering <https://gist.github.com/05b79786403abcb6911fb133fe25bd34>
- python39Packages.azure-mgmt-media <https://gist.github.com/cb3ad4118d268bf4d9a480673c53056f>
- python39Packages.azure-mgmt-monitor <https://gist.github.com/f6abb34f8cfb5a2a34b9d73257f35d45>
- python39Packages.azure-mgmt-msi <https://gist.github.com/cc0ab31e8a6cdf65198df5eb1ceca075>
- python39Packages.azure-mgmt-netapp <https://gist.github.com/524e0e2fdad2c6408772483cccbf8710>
- python39Packages.azure-mgmt-network <https://gist.github.com/a66ba37ae42c7c4fbda63f9aa71e1050>
- python39Packages.azure-mgmt-notificationhubs <https://gist.github.com/52d95944c9eb7a84bbae153e03ede22c>
- python39Packages.azure-mgmt-policyinsights <https://gist.github.com/de8a05a0bd8d4d7f426066600bd452d3>
- python39Packages.azure-mgmt-powerbiembedded <https://gist.github.com/a11fb8d9f1aca49e706b721ec839e071>
- python39Packages.azure-mgmt-privatedns <https://gist.github.com/023c8ad88aafe8ba7a865341eb066be9>
- python39Packages.azure-mgmt-rdbms <https://gist.github.com/37d5f3e465df35ed3dc27fdf44e31865>
- python39Packages.azure-mgmt-recoveryservices <https://gist.github.com/2e486ecb1c6b4861f1388174e56a323f>
- python39Packages.azure-mgmt-recoveryservicesbackup <https://gist.github.com/355d801be6f6d57f53297852327a075b>
- python39Packages.azure-mgmt-redhatopenshift <https://gist.github.com/3886b89ab9d8c8b97c795fd703a7ab20>
- python39Packages.azure-mgmt-redis <https://gist.github.com/43625aaf95b7be5c89cb804ebb5b2525>
- python39Packages.azure-mgmt-relay <https://gist.github.com/e84fe9e8069b50e5e2fff3164b642c6b>
- python39Packages.azure-mgmt-reservations <https://gist.github.com/cc218ac1049c58e36c85c3f51089a004>
- python39Packages.azure-mgmt-resource <https://gist.github.com/2b70284eda660c19125e743a26940a75>
- python39Packages.azure-mgmt-scheduler <https://gist.github.com/766f333eaf05388b16b3c4aed2079259>
- python39Packages.azure-mgmt-search <https://gist.github.com/bb3b2c21402091ee10c653e7e2028bfc>
- python39Packages.azure-mgmt-security <https://gist.github.com/21b7f13f4e6df02572ea6600302bc033>
- python39Packages.azure-mgmt-servicebus <https://gist.github.com/15bed7473bd5355244b62c3d519b0f47>
- python39Packages.azure-mgmt-servicefabric <https://gist.github.com/466b68c0c27f19202f51eb8b01e8fdcf>
- python39Packages.azure-mgmt-servicefabricmanagedclusters <https://gist.github.com/b412d63ed57dc22f0fd6168f32ec470f>
- python39Packages.azure-mgmt-signalr <https://gist.github.com/6aa23d3f20e7599e00e95efab8558adf>
- python39Packages.azure-mgmt-sql <https://gist.github.com/0bda4198bafa9fce954ab103d9e5deae>
- python39Packages.azure-mgmt-sqlvirtualmachine <https://gist.github.com/36788fa4201d11bc3f4b75045eda6cde>
- python39Packages.azure-mgmt-storage <https://gist.github.com/f186ae181406f4d4c349119ca3bb73cc>
- python39Packages.azure-mgmt-subscription <https://gist.github.com/05fd023b15433dd60b59673dfd885d41>
- python39Packages.azure-mgmt-synapse <https://gist.github.com/f4dde7979664424988cbd507e262e8c0>
- python39Packages.azure-mgmt-trafficmanager <https://gist.github.com/882d78aba6c4e3f0cce0867e22dae3f8>
- python39Packages.azure-mgmt-web <https://gist.github.com/8759d76bc8b6966f03e69219ec4ae56e>
- python39Packages.azure-multiapi-storage <https://gist.github.com/9e14f9d9512f03cccac67f219aab5ba3>
- python39Packages.azure-servicebus <https://gist.github.com/f0eb6de3a1ae2c5ba3536f509abf72bb>
- python39Packages.kubernetes <https://gist.github.com/ff8a924eae22bb86b44f5cc6e2f2f756>
- python39Packages.msrestazure <https://gist.github.com/3d4757f2f9b882fd03bddcb9c7ee5ef2>
- python39Packages.oauthenticator <https://gist.github.com/ca1d93d53f6573663858c7c5e2877ec6>
- python39Packages.openshift <https://gist.github.com/3a828fd493dd118b8a73dad0a0858496>
- python39Packages.snowflake-connector-python <https://gist.github.com/fbc1406d70098e2638aaecd24272d53c>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/9b9c4eb6cf72be4f99781197bacb6b13>
- python39Packages.vdirsyncer <https://gist.github.com/c4f7e6c1d30dd9f83a10d295d7ec1770>

  36 packages skipped due to time constraints:

- azure-cli
- python38Packages.baselines
- python38Packages.edward
- python38Packages.mask-rcnn
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.rising
- python38Packages.scikit-tda
- ...

  157 packages built successfully:

- apprise (python38Packages.apprise)
- beets
- beetsExternalPlugins.alternatives
- beetsExternalPlugins.copyartifacts
- beetsExternalPlugins.extrafiles
- breezy (python38Packages.breezy)
- cabal2nix
- cloud-init
- dep2nix
- devpi-client
- dvc-with-remotes
- fdroidserver
- flatpak-builder
- git-annex-remote-googledrive
- gphotos-sync
- hydra-unstable
- jira-cli
- khal
- mailman-web (python38Packages.mailman-web)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- pleroma-bot
- python38Packages.atlassian-python-api
- python38Packages.azure-appconfiguration
- python38Packages.azure-applicationinsights
- python38Packages.azure-core
- python38Packages.azure-functions-devops-build
- python38Packages.azure-keyvault-administration
- python38Packages.azure-keyvault-keys
- python38Packages.azure-keyvault-secrets
- python38Packages.azure-loganalytics
- python38Packages.azure-mgmt-core
- python38Packages.azure-servicefabric
- python38Packages.azure-storage-blob
- python38Packages.azure-storage-file-share
- python38Packages.azure-synapse-accesscontrol
- python38Packages.azure-synapse-artifacts
- python38Packages.azure-synapse-spark
- python38Packages.batchspawner
- python38Packages.bugwarrior
- python38Packages.check-manifest
- python38Packages.discogs_client
- python38Packages.django-allauth
- python38Packages.django-mailman3
- python38Packages.django-oauth-toolkit
- python38Packages.dockerspawner
- python38Packages.drivelib
- python38Packages.exchangelib
- python38Packages.fitbit
- python38Packages.flickrapi
- python38Packages.gcsfs
- python38Packages.google-auth-oauthlib
- python38Packages.gspread
- python38Packages.homeconnect
- python38Packages.hyperkitty
- python38Packages.jira
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.launchpadlib
- python38Packages.lazr-restfulclient
- python38Packages.msrest
- python38Packages.mwclient
- python38Packages.mwoauth
- python38Packages.oauthlib
- python38Packages.ondilo
- python38Packages.postorius
- python38Packages.pyalgotrade
- python38Packages.pyatmo
- python38Packages.pybotvac
- python38Packages.pymfy
- python38Packages.pysmappee
- python38Packages.pysnow
- python38Packages.python-smarttub
- python38Packages.python-twitter
- python38Packages.pyvicare
- python38Packages.requests_oauthlib
- python38Packages.ring-doorbell
- python38Packages.tellduslive
- python38Packages.tweepy
- python38Packages.twilio
- python38Packages.twitterapi
- vdirsyncer (python38Packages.vdirsyncer)
- python38Packages.vsts
- python38Packages.vsts-cd-manager
- python39Packages.apprise
- python39Packages.atlassian-python-api
- python39Packages.azure-appconfiguration
- python39Packages.azure-applicationinsights
- python39Packages.azure-core
- python39Packages.azure-functions-devops-build
- python39Packages.azure-keyvault-administration
- python39Packages.azure-keyvault-keys
- python39Packages.azure-keyvault-secrets
- python39Packages.azure-loganalytics
- python39Packages.azure-mgmt-core
- python39Packages.azure-servicefabric
- python39Packages.azure-storage-blob
- python39Packages.azure-storage-file-share
- python39Packages.azure-synapse-accesscontrol
- python39Packages.azure-synapse-artifacts
- python39Packages.azure-synapse-spark
- python39Packages.batchspawner
- python39Packages.breezy
- python39Packages.bugwarrior
- python39Packages.check-manifest
- python39Packages.discogs_client
- python39Packages.django-allauth
- python39Packages.django-mailman3
- python39Packages.django-oauth-toolkit
- python39Packages.dockerspawner
- python39Packages.drivelib
- python39Packages.exchangelib
- python39Packages.fitbit
- python39Packages.flickrapi
- python39Packages.gcsfs
- python39Packages.google-auth-oauthlib
- python39Packages.gspread
- python39Packages.homeconnect
- python39Packages.hyperkitty
- python39Packages.jira
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.launchpadlib
- python39Packages.lazr-restfulclient
- python39Packages.mailman-web
- python39Packages.msrest
- python39Packages.mwclient
- python39Packages.mwoauth
- python39Packages.oauthlib
- python39Packages.ondilo
- python39Packages.postorius
- python39Packages.pyalgotrade
- python39Packages.pyatmo
- python39Packages.pybotvac
- python39Packages.pymfy
- python39Packages.pysmappee
- python39Packages.pysnow
- python39Packages.python-smarttub
- python39Packages.python-twitter
- python39Packages.pyvicare
- python39Packages.requests_oauthlib
- python39Packages.ring-doorbell
- python39Packages.tellduslive
- python39Packages.tweepy
- python39Packages.twilio
- python39Packages.twitterapi
- python39Packages.vsts
- python39Packages.vsts-cd-manager
- s3ql
- semiphemeral
- turses
- vcstool

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/twilio/default.nix:44:5:
```
   |
44 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
