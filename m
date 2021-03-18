From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: cleanup, format, remove ? null from inputs
Date: Thu, 18 Mar 2021 00:13:55 +0000
Message-ID: <116676.c801522724@nixpkgs.nixlore.dev>
In-Reply-To: <116676@nixpkgs.nixlore.dev>
References: <116676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116676#issuecomment-801522724
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116676` at d6772e3a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  57 packages marked as broken and skipped:

- bless
- cassandra_2_1
- cassandra_2_2
- credhub-cli
- gitin
- go_1_14
- gogoclient
- lefthook
- libsForQt512.discover
- libsForQt514.discover
- ...

  2 packages failed to build (new failures):

- pcstat <https://gist.github.com/4b170f8d6c76d5b9df9d9f5d5ccf8dea>
- serfdom <https://gist.github.com/89e5c70a600c47b4cf11fd48b32dd4bd>

  833 packages skipped due to time constraints:

- act
- adapta-gtk-theme
- aerc
- age
- air
- alertmanager-bot
- almanah
- amass
- amazon-ecr-credential-helper
- amfora
- ...

  380 packages built successfully:

- _3mux <https://gist.github.com/c6275aade6c74fe17cd29d07fb938769>
- antibody <https://gist.github.com/54c7c7086d452e083ea47317a90c959a>
- apacheKafka <https://gist.github.com/6f5c440c6baf00812cd162596d7ca849> (apacheKafka_2_6)
- apacheKafka_2_4 <https://gist.github.com/4a0d1bb033d75536245659795ec72cc4>
- apacheKafka_2_5 <https://gist.github.com/48b4818c4e2e2e686095736e7a2a08b8>
- appgate-sdp <https://gist.github.com/bf20ca15be8be39a89713b69500ee910>
- asciigraph <https://gist.github.com/acda845670f8ed327d3bf8223a9e6cbb>
- asmfmt <https://gist.github.com/ce846fee42dcc636bf3e0eb27225f49c>
- aws-env <https://gist.github.com/1758c03c004bd1f53753d4cbf54ace90>
- aws-rotate-key <https://gist.github.com/a4dea8677801d041a77676375a87c378>
- azure-vhd-utils <https://gist.github.com/52b6dbca627d344468e80beb92871edd>
- buildozer <https://gist.github.com/72dc83113c371fc5729dc334e7f1137b> (buildifier ,unused_deps)
- bazel-kazel <https://gist.github.com/c55f5f7c862dfc349bc051592044b158>
- betterlockscreen <https://gist.github.com/6b985b62da2a670c9698f8f8b318e369>
- boohu <https://gist.github.com/ede805d515d0cda4d0593c8ce4199570>
- brickd <https://gist.github.com/198cf1062b052eda5523bcd67a537419>
- brook <https://gist.github.com/1c4ec5f9fc77b2474ace97a12eeff9f3>
- btops <https://gist.github.com/7a9da71175956a12e407b0b8d247a30a>
- buildah
- buildah-unwrapped <https://gist.github.com/b37511ebf9ad3ec06400d879176bf16f>
- buildkit <https://gist.github.com/4d3e5af21e2e36756b9907d983ac3989>
- caffeine-ng <https://gist.github.com/fd890208c2fbf7b689bcf2b55a247e16>
- captive-browser <https://gist.github.com/edc9cb251be6820fd7b78959f68590d3>
- cassandra <https://gist.github.com/4c489f20e05aae52aa35195e078b78e8> (cassandra_3_11)
- cassandra_3_0 <https://gist.github.com/7998fd76f411581943f1963e3b21b11d>
- caudec <https://gist.github.com/9e2bc72fea50ea24a5fbdb0938c50dbb>
- certstrap <https://gist.github.com/60e762df3910f0be1ac2c4ef9a25c9bc>
- checkmake <https://gist.github.com/7b3c51232678f02ddafdce0fcade9c4d>
- checksec <https://gist.github.com/0a4470db58693edac774cf18c0147cfa>
- claws <https://gist.github.com/d8d7bf5b55ed8c86e7ed32ba415e5ec5>
- clipman <https://gist.github.com/6d0486d19ef8906823ef9979034df990>
- cloud-sql-proxy <https://gist.github.com/6cc08408a7950137df488f79415b3e5c>
- cloudflared <https://gist.github.com/791a81840d5250535a093ea12fc7573a>
- cni <https://gist.github.com/f4ef79f6521d28862eac3efdbfcaf938>
- codesearch <https://gist.github.com/493a46e7c2f7f88a6a00b93a6543f55e>
- compile-daemon <https://gist.github.com/0b0b74049cfc21d6bb718ac26e7ecc2d>
- container-linux-config-transpiler <https://gist.github.com/30ecc7bba4a8c602cfd6b61bed348a42>
- containerpilot <https://gist.github.com/3e1342dd2233db3a62ae5edcd9fff29b>
- corgi <https://gist.github.com/9c80dc757bd6589d3c0cb5ea95d69dfa>
- croc <https://gist.github.com/8e6f089467297d05d16fdbadd6a69968>
- crun <https://gist.github.com/5ae3619a06f4f000e0012e406fadcf54>
- cshatag <https://gist.github.com/60e7c34faacbf633c57611106f8bac39>
- curl_unix_socket <https://gist.github.com/f63bea7417fad09612345944c65627c7>
- curlie <https://gist.github.com/9224a10db8ca00bb3a3dde59fce87522>
- dapper <https://gist.github.com/d8ba07604d8526f9fda7e429a8d26df8>
- dbus-map <https://gist.github.com/6142941eb4ecbbdb3063a2b2f6bdee70>
- deadcode <https://gist.github.com/4dcaa29d93476c6c61659caff05992f2>
- deis <https://gist.github.com/f0602061d3172bbf2bb0bb891b33bb53>
- deisctl <https://gist.github.com/48fb91f50d8e0cfef0ce2441079224b4>
- dep <https://gist.github.com/ad05cbfb0bd487ae3b0e3b07265e4b4e>
- dep2nix <https://gist.github.com/a5ec8a161c55d90c6dd732192a27137f>
- devd <https://gist.github.com/8f9c7b89511f15b16f6d21c1e5622ae3>
- diskrsync <https://gist.github.com/bbaa817522dd8c47231ff9e695af0b0f>
- docker <https://gist.github.com/cca48b0ea3ec3f1498bc8100b99f4d1d> (docker-edge ,docker_20_10)
- docker-credential-gcr <https://gist.github.com/7acf00459a03bc7081eccbe49ae3b111>
- docker-credential-helpers <https://gist.github.com/18fb4709460afb9edc09538ff92e35dc>
- docker-gc <https://gist.github.com/129bf97544d3e1c1e457c9481f40e26d>
- docker-proxy <https://gist.github.com/6e8670f55ead355de4514d834999d13a>
- docopts <https://gist.github.com/21cbc40c3e8901387994ba52b172c459>
- drive <https://gist.github.com/8c0a712439213320e4823791d1f73c6c>
- dstask <https://gist.github.com/d04b2ade738c3a1175ff1a634ec56235>
- duf <https://gist.github.com/6e74bc811b90e674c20039df900b44e6>
- easyjson <https://gist.github.com/9a8aa6cb983ef90bf1e4516832f6a5ab>
- elfinfo <https://gist.github.com/0b14879002d719cb5c19819c5486ca43>
- envconsul <https://gist.github.com/1457315fd665dad345384f2a2ac8ea3d>
- envdir <https://gist.github.com/2f171a13cc9baa9eb35c6e2ed9ca0893>
- envsubst <https://gist.github.com/b59564b336621c6e817031f102b59947>
- evmdis <https://gist.github.com/b0e669cdaa36c096dbadb4ca5fac1cfc>
- fac <https://gist.github.com/9058767c1fb5a1926c1f3d9ea0b45508>
- filegive <https://gist.github.com/a3d68b1559bbb38ad509a3bd73f854c2>
- firehol <https://gist.github.com/1698270ecba344051cdfbec28d503c30>
- fsql <https://gist.github.com/340c4ca822d7ce2a9f5e32457edd4908>
- fwanalyzer <https://gist.github.com/5d5261a88aea211a4d96202f621e7e15>
- fzf <https://gist.github.com/addded7231153e32434284d478bcf9c2>
- gawp <https://gist.github.com/0ced18f4f77c50f739f75a59a18a5bce>
- gdrive <https://gist.github.com/56a0b2b278c88f5404404c18703d2e77>
- geoipupdate <https://gist.github.com/0c1d1d51cb3f87e1d1ba6c93c023aeb1>
- git-annex-remote-b2 <https://gist.github.com/c958ff218884e9adc8cad5417af9e30e>
- git-appraise <https://gist.github.com/76c9c1a40e5ebb9b9c23c7ab5e12c2ab>
- git-chglog <https://gist.github.com/be092c44e02671677b367e6392580728>
- git-codereview <https://gist.github.com/d3ac13724d594a82f15bf034c87a797e>
- git-lfs1 <https://gist.github.com/70f17fec1352531b03b0d31d438e30b4>
- git-sizer <https://gist.github.com/2c1ad77987c9fba16df1c1985f61e842>
- github-release <https://gist.github.com/a209a3c98ec19f0dfaf4f5559f687f1c>
- gjo <https://gist.github.com/c3a6dd037607c9d178347dd1fc4bd797>
- glide <https://gist.github.com/983698857bd75d5c3e6d0ed20b917be5>
- gllvm <https://gist.github.com/f52442d03990bd5d1bb1cead630368ca>
- glock <https://gist.github.com/f05e311e1686fc234763fd3ee557f262>
- go <https://gist.github.com/80f1a0865c4f2314dcd998ede149e8a2> (go_1_16)
- go-2fa <https://gist.github.com/278b6b054d3a82becbe7e4758a50d648>
- go-bindata <https://gist.github.com/51d75cadee0c90fa34498b184acae3be>
- go-bindata-assetfs <https://gist.github.com/9b96dc7993be2e6aaacaeee8745c7c06>
- go-check <https://gist.github.com/0b87ff5f752f36c580d57a34d2684b95>
- go-dependency-manager <https://gist.github.com/dd571f276d31678ad70236a5799933fa>
- go-jsonnet <https://gist.github.com/1a133415871ab9bbdf8eb3ea55ab92c9>
- go-junit-report <https://gist.github.com/2dd461b270f933ed34b48492cb4250e2>
- go-langserver <https://gist.github.com/6e3844951a9514cac45d39eef0acf4cb>
- go-md2man <https://gist.github.com/54b9b28fc9d46e58b2946f74c9270495>
- go-motion <https://gist.github.com/789ada52f3cbda475dfa4215e59b04ea>
- go-mtpfs <https://gist.github.com/e1ce66346a28593a0c9178b90a76f5c6>
- go-outline <https://gist.github.com/a0e28c5ffbf02b280220fb9615574f45>
- go-repo-root <https://gist.github.com/7cfa7123371aadbb4ca71790f5e53c96>
- go-rice <https://gist.github.com/7c9780099a35bed7bf969b184c234681>
- go-sct <https://gist.github.com/a8ae194f2ecce4d74186bfe1ad1b0ad0>
- go-symbols <https://gist.github.com/6ee7be57be014faab1a7c25d5d4f107b>
- go-task <https://gist.github.com/7a81519ff053c6f4fbb4c179de746e86>
- go-toml <https://gist.github.com/ea4768b5ba1cdab03536ce88c860c14e>
- go-upower-notify <https://gist.github.com/1f76a7751b3276504b66c8fcb9919ed0>
- goa <https://gist.github.com/79a1f26a2846e4207a72b5f7181ed4bf>
- gocode <https://gist.github.com/b1bd1cf4dcd4344116e1649a1f010766>
- goconst <https://gist.github.com/935faef0b2c1afe7a7e89284ce0871cc>
- goconvey <https://gist.github.com/ffce94654b2bae53ace9e293b6ad62b5>
- gocyclo <https://gist.github.com/0cb7f3e1aee9c0b691c03645caed805b>
- godef <https://gist.github.com/9516b9e063771c74d6621037e0be252e>
- gogetdoc <https://gist.github.com/e788ae5f667e7de820d823a57e4bbdef>
- gohai <https://gist.github.com/7c7fd624bbd3b924790ed25f4ad34c67>
- goimapnotify <https://gist.github.com/be39da4254fcb25c70a77f3cf5ce033d>
- gojsontoyaml <https://gist.github.com/39e8b2778990f82e08425116012e6633>
- goklp <https://gist.github.com/73af1ff45ccc68ae3c3ccb1af6261cc8>
- golint <https://gist.github.com/8140efae7cd6b563d1955eb914df4c65>
- gomatrix <https://gist.github.com/a06707975d1f86c86e3107463928469e>
- gomodifytags <https://gist.github.com/d06265f3d63b8a9b319e8b19383d810b>
- gopacked <https://gist.github.com/253f11549a02a9828e584ddd990085d5>
- gopass <https://gist.github.com/fdf0d8aa5c934b7a4d4fb4a2b15943b9>
- gopkgs <https://gist.github.com/e86f122bbdf5a90514c45316a4f07272>
- goreman <https://gist.github.com/dc98e385e1ecad2f7d467d13fef9ed9c>
- gosec <https://gist.github.com/281ad8ef633e99a746fe9946a0627b6f>
- gosu <https://gist.github.com/b412c6ceb8c75ce8ee5285099403fb9c>
- gotags <https://gist.github.com/380ce5342e999c9634d91a7bc5602d48>
- gotests <https://gist.github.com/295e6b3ae9ec8bb97ff074dd405c69cc>
- gotestsum <https://gist.github.com/67d55bca52778cf24beff431a57bc509>
- gotty <https://gist.github.com/23800dea21f608617a99fc7361d6f4fa>
- govendor <https://gist.github.com/2d51031215ce4d9a63fcea8565e15c7c>
- govers <https://gist.github.com/75c22e470aafb0b55a7d9b942b5f887e>
- gox <https://gist.github.com/d0ef70d727806552af993a76bae76e08>
- grafana_reporter <https://gist.github.com/e036e0bec321e1d1c7d016e676b443db>
- grml-zsh-config <https://gist.github.com/46ad08c103e8dd409f4b26388bfdc979>
- grobi <https://gist.github.com/2ac987da8124ed97bd6d4f6c1b35b57e>
- guardian-agent <https://gist.github.com/44137e16f93bba2035e6912a96ebbb4c>
- gucci <https://gist.github.com/8211d7de7b8227ec3083a7d838fa096e>
- gx-go <https://gist.github.com/c1b2d63af34d7d6a26189c220714b31d>
- harmonist <https://gist.github.com/1351478332ee4034e34fd50549f86226>
- hecate <https://gist.github.com/84d2b37f8249c88d45ab3f3f538de58a>
- hetzner-kube <https://gist.github.com/a4541833ca8bb5863d0ba29394be1500>
- hivemind <https://gist.github.com/f07804c96e540736f987345a0a0bea04>
- hound <https://gist.github.com/71c60db44f58181cc301ef80d1c6aa04>
- httplab <https://gist.github.com/22f87c655eced65fdb5eee72d74df76f>
- i3cat <https://gist.github.com/ab36c3eded0d292d895dcafe60fd3eb9>
- ical2org <https://gist.github.com/54627011a9e3c7949f84adff7ffdafba>
- iferr <https://gist.github.com/60202d4a0b79a517e20065d65aa72d1b>
- ijq <https://gist.github.com/50b76d94c072bd40eee571cdb6571a3c>
- impl <https://gist.github.com/5ba4c673265a66860d7db1104e036ee9>
- ineffassign <https://gist.github.com/ce45c7da8446d246f06fda50e45b3dda>
- interfacer <https://gist.github.com/a5eacdae426e513a78ab1b82b11dcd21>
- interlock <https://gist.github.com/10945c3f87f727c4158b3e6c6bf60f06>
- inxi <https://gist.github.com/ccb1c79279a7a5c2cb6a0285e6fe9395>
- ircdog <https://gist.github.com/806c996528ec48086d56e330b290c991>
- jd <https://gist.github.com/45c907f2090dcc78766a25bf7c728e32>
- jid <https://gist.github.com/46aa7a75b99b03a6e416d45d45b8d7f5>
- jmespath <https://gist.github.com/6b5d6856549c5e2b3138658f9c37d433>
- jp <https://gist.github.com/dc2d498d4a97cf8949afe9f47c31aa61>
- jpeg-archive <https://gist.github.com/f2c669f136ef386649c3033ceb0792b1>
- json2hcl <https://gist.github.com/02e06094112351a30b36c81fbf807823>
- jump <https://gist.github.com/f46f71fcc8ba17f07634498663a6961e>
- kexpand <https://gist.github.com/7bd836509b909f3cbfda6a40cc4289fc>
- keychain <https://gist.github.com/736ccbf6322f284fe4d9dc6082a67173>
- kontemplate <https://gist.github.com/ecf481e88dadabab7f2034ca21db8504>
- kt <https://gist.github.com/4cda686fb0ac08f446d5a7ec1e28a267>
- kubectl-doctor <https://gist.github.com/f35601a619b56d8569a08ed904ca6a71>
- kubeval <https://gist.github.com/2ef997482a253952eacb2d7b357039bd>
- lazydocker <https://gist.github.com/333fe2bff5928d400d35e4051a8e0dfa>
- libgen-cli <https://gist.github.com/3036d67a942d021bea0077509f1e99f3>
- llpp <https://gist.github.com/5d09626aa90d4e259b910220efce5788>
- lnch <https://gist.github.com/3d52de196b37d97c0eee82c9e29ac9f6>
- lndconnect <https://gist.github.com/f19e3807543d19df304113f64c06f89b>
- localtime <https://gist.github.com/cd68ee34965f810ef86eaf33a2e52488>
- loccount <https://gist.github.com/19a122419fdc44ea43d0b6d474d95fc1>
- madonctl <https://gist.github.com/56241737247f9498260ce0dca975c0e4>
- mage <https://gist.github.com/80772edc482967ff08cc6000df74041b>
- mailhog <https://gist.github.com/794207cd64626372dc7a605bbe684598>
- maligned <https://gist.github.com/eb4d8a2e1ec357f62bb1817551a813dc>
- manul <https://gist.github.com/97d6ecfa03b9411d878ae8fb20c9c786>
- marathonctl <https://gist.github.com/1ec38d0a1501a543ae588fc82c05f1fb>
- mesos-dns <https://gist.github.com/7fb9181a78955c8c5e9f07f88ecacca4>
- minica <https://gist.github.com/66851d7c6e7ba24df54766897d0d7314>
- minify <https://gist.github.com/37a0ca2a8ed0f55eb9380349881f9f28>
- mmake <https://gist.github.com/88fd3b34e9e235c8e64a12a240822fc8>
- mmark <https://gist.github.com/ff0d7d1385713010f58bf4f5ba46ad88>
- mmv-go <https://gist.github.com/e4d730fd652a330040a80728a8238083>
- mob <https://gist.github.com/52c629090a849648874bf7a46f03ee23>
- mockgen <https://gist.github.com/93424fbee65da3e6e20e4f9576ed0767>
- modd <https://gist.github.com/0f155b5534e59e3c183e3afa2441c367>
- molly-brown <https://gist.github.com/01a415a721386b893041d58318323853>
- mop <https://gist.github.com/f05282d01b1ffc348150379f766ed8c8>
- morph <https://gist.github.com/eb30380e67ad4e2ac22de0a71d851b1d>
- morty <https://gist.github.com/4ffbeb3738effc3f13b613fd6aff4d6f>
- mpd-mpris <https://gist.github.com/6507f2b4a81013c0a5696fd35d0fb8d9>
- mqtt-bench <https://gist.github.com/a208db8045fe62551bb88e218ceb04ac>
- multilockscreen <https://gist.github.com/4ec78a35eb8309049a519392f0b27e74>
- mustache-go <https://gist.github.com/be0c76ce1d09f44144f6cd5605933365>
- nats-server <https://gist.github.com/9f72eaa0931d0373101f3842b8d23d70>
- neo-cowsay <https://gist.github.com/982b0581430ee180a60677f6c3ba1d24>
- nix-build-uncached <https://gist.github.com/0d178bf618080130d3f12a52459ea4e3>
- notary <https://gist.github.com/4e4a2a1ab75ffda17c6ed3e5a7e9b5e3>
- nvimpager <https://gist.github.com/10d0daf25f53665a563f8c04bb4d121e>
- obfs4 <https://gist.github.com/a76a7e15c51a0c6ea6af5380cd07410d>
- oci-image-tool <https://gist.github.com/bb4c9ec62a38c494988fd60c7663214f>
- onboard <https://gist.github.com/d761db790c63e2e62db03544393b77c2>
- overmind <https://gist.github.com/4b5cd38f21d26b99122b27f4ab2cc2ba>
- packet <https://gist.github.com/d716fdcaf9bc7f8e76ab4f3f9c463ad7>
- paco <https://gist.github.com/27a3f2421527429638fad26fa97c66f4>
- pantheon.switchboard-plug-a11y <https://gist.github.com/c374a5223efbd0b631eb1da97d2a185b>
- parallel <https://gist.github.com/827c8d458129d7991aabd20ab567c76f>
- pass <https://gist.github.com/fd8071dc355e7b3421c4bbc28b3b773f>
- pass-nodmenu <https://gist.github.com/77d05021e4b7a328b4636edaa6d9ff83>
- pass-wayland <https://gist.github.com/d17a70a55488d8746ec02459da9a6a0d>
- passExtensions.pass-audit <https://gist.github.com/cbd4938d16b3d2f8a129b6bcb7a3d8a9>
- passphrase2pgp <https://gist.github.com/9e42a4e2ed394ccb942270ff1f579000>
- pdfcpu <https://gist.github.com/99f118b2c5e37373ac6019491aa61f45>
- pet <https://gist.github.com/dc55fbcb10bdcc82f56a97b71203fe23>
- pg_flame <https://gist.github.com/c13df5b845f8a1c373b570e8df4e9f53>
- phraseapp-client <https://gist.github.com/93fd6872ee2efc1b5532d187c4571b51>
- pixiecore <https://gist.github.com/3ca7e8ceaab791be362166609e7becf4>
- platinum-searcher <https://gist.github.com/40a06e66e3987dcb5e39f49fc705e4c3>
- pmutils <https://gist.github.com/0e64172ab22b340c345a913c5f4672c8>
- powerline-go <https://gist.github.com/6d1b8fbdae64c83ea4628d2d5bc71c24>
- pprof <https://gist.github.com/d2a9e69cce146e062f88e171b8d16f51>
- procps <https://gist.github.com/cc67a93b0bbafb5899572e08795edf6f>
- profile-cleaner <https://gist.github.com/0714158be8575cfdd95e5d2d2051612e>
- prom2json <https://gist.github.com/2f2ea8e727360828368c45ae6b8a174d>
- prometheus-artifactory-exporter <https://gist.github.com/cfb1b7c871a9255faf57d02d700d068a>
- prometheus-bind-exporter <https://gist.github.com/517992201df8f357b9ec4f4676411302>
- prometheus-collectd-exporter <https://gist.github.com/db3c8694b46a4f7d9c4bc9155e669674>
- prometheus-dnsmasq-exporter <https://gist.github.com/076e61b81ce028bbc6e24137e69e4855>
- prometheus-dovecot-exporter <https://gist.github.com/462ca800cb0800f5897994bdf518ec49>
- prometheus-fritzbox-exporter <https://gist.github.com/793b676700c5bd78c66e90f5ee05011c>
- prometheus-haproxy-exporter <https://gist.github.com/d2725236a6c5911d4a9bcfd4ed5d271d>
- prometheus-jitsi-exporter <https://gist.github.com/769102769256f3118d6b0dde30ff3719>
- prometheus-mesos-exporter <https://gist.github.com/b586b4ab94b56e8ecb90d7cea8817190>
- prometheus-minio-exporter <https://gist.github.com/94e003fd628075030398993e4426e4ba>
- prometheus-mysqld-exporter <https://gist.github.com/ccd36d418a61a409ff374de2722ed917>
- prometheus-openvpn-exporter <https://gist.github.com/f86d3e01be33944c6b480bffdd9b09d3>
- prometheus-postfix-exporter <https://gist.github.com/68f58c455ceb4b21236c55ea1976b35b>
- prometheus-redis-exporter <https://gist.github.com/beb28914d3b908f17858355c0a783806>
- prometheus-statsd-exporter <https://gist.github.com/08a8e4da32db56d9dfb8a227bb9fafa6>
- prometheus-surfboard-exporter <https://gist.github.com/28414ee1655febc7602dc52431751329>
- prometheus-systemd-exporter <https://gist.github.com/affdc09d07b3de2ab154686860f3dc80>
- prometheus-unifi-exporter <https://gist.github.com/0a83bbb82880ee208003bd92ac3b34a7>
- protolock <https://gist.github.com/0dd7cffeb941133c447d54fd8f78e826>
- protonvpn-gui <https://gist.github.com/2469206da667a7a90dcfcc0aac071aa5>
- ps (unixtools.ps)
- python38Packages.dask-gateway-server <https://gist.github.com/9275b7ace5c2503e682d288a89fc1555>
- python38Packages.glymur <https://gist.github.com/10b0bface92369d1a5ad4280e5305151>
- python38Packages.py3status <https://gist.github.com/e5a86e5de48633d42d9a399effe97801>
- python39Packages.dask-gateway-server <https://gist.github.com/eec8cc1712f0c68243d914f3a3141e07>
- python39Packages.glymur <https://gist.github.com/29d87bb65a190882dc113cf33d18aaf0>
- python39Packages.py3status <https://gist.github.com/ec219168279ed4abcb661d03250c6ded>
- python39Packages.pyres <https://gist.github.com/2be6373573afe8701964f524a0e90919>
- reflex <https://gist.github.com/e401e244b43ebbd26c73167b9ffb855b>
- reftools <https://gist.github.com/416d6bf43587b930dbd639327683cb5e>
- renderizer <https://gist.github.com/41fcff2b3ae0fa02f22a929c64f68c01>
- richgo <https://gist.github.com/35d30efa76adc3f4945fc69a76585bd8>
- run <https://gist.github.com/1d4afbc0d163b97523219af3254b917e>
- runc <https://gist.github.com/2b62e24f90f2e68e990d5bcb90c7511e>
- s3gof3r <https://gist.github.com/c87cb4a30b18d6a437336a64eb9887a3>
- safe <https://gist.github.com/85a7941f4732de8d9f349a4d81142370>
- sampler <https://gist.github.com/9fa62c5bd6b00e99dbd55884d1f467a0>
- sanoid <https://gist.github.com/23847bdc2c73e1e4fc02e5eecad1e126>
- scaleway-cli <https://gist.github.com/816d7f2186f6abd4b2eab609bee13238>
- scmpuff <https://gist.github.com/ceedf1ed009c5d4dc2694e3f522cf274>
- screenfetch <https://gist.github.com/96f22c584de34616d7047739fba1e620>
- shadowfox <https://gist.github.com/f10fe9283ff88ab423d59321770db928>
- shfmt <https://gist.github.com/fb1eef311d759a1b45edd3580b364a05>
- sift <https://gist.github.com/32a2d2d0295728bab5330f032783c0a8>
- simplehttp2server <https://gist.github.com/9fc9b271446796138c54f0afb759d53b>
- slack-term <https://gist.github.com/5af4670a7c82c05b0b045c7dc3e08a8b>
- spicetify-cli <https://gist.github.com/7ff957a025080a88ff7e580cd4b1ffd8>
- spicy <https://gist.github.com/f125a73fa78e220cc9d4e3a09bd071fc>
- sshuttle <https://gist.github.com/53bba424977ea7874e9cf08156a523a8>
- summon <https://gist.github.com/a11c3c9cfe60bcc32961c2a1081fe3f4>
- syncthing <https://gist.github.com/b124cf3c3260433f192f724e1c61c158>
- syncthing-relay <https://gist.github.com/b7a5b24a0b987613ac2b63eac997126f>
- syncthing-tray <https://gist.github.com/b902b6492598aa81565b6c19dbe46bb5>
- sysctl (unixtools.sysctl)
- systemd-journal2gelf <https://gist.github.com/ec10e33c775b3909fc0819fc4f79881b>
- tdrop <https://gist.github.com/9940883cdaa5a46de5ea23837d5487a2>
- telepresence <https://gist.github.com/a2aac5c7e6e8b39cf70ba60fe9b07585>
- terminal-parrot <https://gist.github.com/0e0589822b6c96c31a76ccacf4a50d6a>
- terraform-inventory <https://gist.github.com/65cf68bb6be843b49d74fb70d5792918>
- terraform-providers.acme <https://gist.github.com/3b8c05ccb1c20e08e5761092d7205917>
- terraform-providers.akamai <https://gist.github.com/15a5ddd4f2e9c018d7245b3e9e65310b>
- terraform-providers.arukas <https://gist.github.com/502f4417bd6b232441eca9200edaf74e>
- terraform-providers.auth0 <https://gist.github.com/7e240cc9e6449a02ad83f46cd9ea4081>
- terraform-providers.aviatrix <https://gist.github.com/0b5db65af8e6ace76a508c36178f8e79>
- terraform-providers.bigip <https://gist.github.com/396b4f01bff4757805857c8f9b6e04c3>
- terraform-providers.ciscoasa <https://gist.github.com/d96ad8fb5ed557f5cdbcf51f8a09ce0b>
- terraform-providers.clc <https://gist.github.com/4d68ad9f0812fc04a8f9310a54ea1b9a>
- terraform-providers.cohesity <https://gist.github.com/ea07968f83c72709d2bd910ab2c40dd9>
- terraform-providers.datadog <https://gist.github.com/bdd0ac04982b1954323e5230e5826bd1>
- terraform-providers.dme <https://gist.github.com/f848ded873d4921e9170f92a172ab12f>
- terraform-providers.dnsimple <https://gist.github.com/5765e8a62f0b0db031aa7f8769bc49d1>
- terraform-providers.docker <https://gist.github.com/deba6533085108fa31a73a75c867a155>
- terraform-providers.fastly <https://gist.github.com/ea1bfadf56d1f1ebb7d467c7b0ca35b4>
- terraform-providers.fortios <https://gist.github.com/627beb9a121d75daf7b48203868c417f>
- terraform-providers.gandi <https://gist.github.com/36665c7817996567f08ffeecb8a6bf74>
- terraform-providers.github <https://gist.github.com/1167d52da85fbbe346afdad766570f2d>
- terraform-providers.gitlab <https://gist.github.com/8ebe04d9cbac8cd96942645d3756dcd3>
- terraform-providers.influxdb <https://gist.github.com/282e8866c35056b96cc41272083151e3>
- terraform-providers.jdcloud <https://gist.github.com/c5274417dbb123cac5281a965f906086>
- terraform-providers.ksyun <https://gist.github.com/a11455739e04a965ad5b7970067097f4>
- terraform-providers.launchdarkly <https://gist.github.com/f8ee78d4ca5e8cfa2da3aca46d22319e>
- terraform-providers.librato <https://gist.github.com/0d7e97d8dd3e0b194f141a664c7d2100>
- terraform-providers.logentries <https://gist.github.com/d70a3b289e3370eed5d16d50a08b456f>
- terraform-providers.mailgun <https://gist.github.com/2ee18739c60d5b85f74fb0d231574aa1>
- terraform-providers.matchbox <https://gist.github.com/cbce24961cddaae41ed8373549704274>
- terraform-providers.mysql <https://gist.github.com/8e61dac2ab98f37385627a8acea9cc34>
- terraform-providers.newrelic <https://gist.github.com/d0aa2e86fc7d63b62da9b9d9bd7db3d7>
- terraform-providers.nixos <https://gist.github.com/6125827e93f5b12fb5c5afe5be54d0ee>
- terraform-providers.ns1 <https://gist.github.com/f1a92c8bfabfa2231af5ab1b420b8af1>
- terraform-providers.okta <https://gist.github.com/bad7a8bc1f2d70de7f70e3463c01889e>
- terraform-providers.oneandone <https://gist.github.com/f342431fe916e98d5f2a9a1a50febe33>
- terraform-providers.opennebula <https://gist.github.com/6ea8c572cd7e263ecccb11f2f39c1ebb>
- terraform-providers.opsgenie <https://gist.github.com/eaf43848973b645a6c77f2c3e86f2d1d>
- terraform-providers.oraclepaas <https://gist.github.com/ee326992cac973f524e8600df2b1df72>
- terraform-providers.panos <https://gist.github.com/769e0dccfaf0ec0d67301d479adaa92d>
- terraform-providers.powerdns <https://gist.github.com/38b6cff65acc8625715a8b5c77653509>
- terraform-providers.profitbricks <https://gist.github.com/8424b7e850bbeb9256e1918c9000ef53>
- terraform-providers.rancher <https://gist.github.com/c1a2bec40f07b7991e1e00da72111bbb>
- terraform-providers.rightscale <https://gist.github.com/f3b37c02713a4cbf731a36137cb153f6>
- terraform-providers.runscope <https://gist.github.com/175d13347539bbc2aba1f0a8ba3a2591>
- terraform-providers.secret <https://gist.github.com/6dbf5599e90f9f02062a8947ec72adc9>
- terraform-providers.segment <https://gist.github.com/bb065a20187aad92d46727b4c1971034>
- terraform-providers.selectel <https://gist.github.com/c673e4787c0abadf7b8ed4c383bdf241>
- terraform-providers.softlayer <https://gist.github.com/f4d33168784168bbb094370c5c4d4c78>
- terraform-providers.sops <https://gist.github.com/bd7af12fc694e75f88d6fdbcc8e71c85>
- terraform-providers.telefonicaopencloud <https://gist.github.com/afcdac01ae35cbc524a7e9b1baafb8fe>
- terraform-providers.tfe <https://gist.github.com/c8ad2f82b92f9413c97649814126e3f3>
- terraform-providers.time <https://gist.github.com/4bfd0d90cf604eb050386ef977a4a930>
- terraform-providers.ultradns <https://gist.github.com/c7fe44ff00eedf53eef16195e802e7df>
- terraform-providers.vcd <https://gist.github.com/1f0867b5ca03ee6ba889cd42f3198f40>
- terraform-providers.vra7 <https://gist.github.com/1dc4c5a950d54e95cb1e2ff3c51458bb>
- terraform-providers.vthunder <https://gist.github.com/41ab5c9d08c267434f91cc0da9875f0c>
- terraform-providers.wavefront <https://gist.github.com/7eb2bd47e2d22eba127627a8fbb55a15>
- tewisay <https://gist.github.com/c2f0a9ff930318a60ad3e1baf039b94b>
- tfk8s <https://gist.github.com/2451874f3b3c28626251f55346c44a1e>
- tfsec <https://gist.github.com/be7e1dd35fc06c30e4bb9b50f4ca1b7e>
- thefuck <https://gist.github.com/9f1a36fae0151ab3b2db4d1e9f252042>
- todoist <https://gist.github.com/8e0104952561cceec829b7769ba61cf0>
- toxiproxy <https://gist.github.com/635de21ccd20ed81403a1f9e5143b819>
- tty-share <https://gist.github.com/52b02c7c17cbff14c8b101677c7ef339>
- tychus <https://gist.github.com/b4fe8bf1cd073771719a5c4748d4eee4>
- ua <https://gist.github.com/0a32f33e07cb682a889d232ae72987a7>
- unconvert <https://gist.github.com/fbaf3a4efd7ec1790a82d501f2ead868>
- unixtools.top
- watch (unixtools.watch)
- up <https://gist.github.com/87e2b1ce40b52611cf01a77740fc73be>
- vend <https://gist.github.com/be1442374c850afd4aa9732507893b5c>
- vndr <https://gist.github.com/f7ac7f39d13649b4171f1a5b4e11d4c0>
- vultr <https://gist.github.com/88c81f5eb3496939a3df4497808b8dfb>
- waitron <https://gist.github.com/a77b04592b67692021d17dfdc5472d00>
- wally-cli <https://gist.github.com/05a1cab488b040c3b2c0e522f71c290e>
- webhook <https://gist.github.com/24ae0203ead582394e8762fd800f93fb>
- wego <https://gist.github.com/e23466846466e8a9f14cb569a9802468>
- wireguard-go <https://gist.github.com/441330272150614ca6103673faf1834c>
- wireguard-tools <https://gist.github.com/57ae291beb45a87b2785dcbe6a87b6a1>
- wormhole-william <https://gist.github.com/53812dd4c9660a20f0c1c94e7266177b>
- ws <https://gist.github.com/332ed002be59d0dc5bc6868a35b4535c>
- wuzz <https://gist.github.com/e2f78a0dc0262b55dde680e41ff45cda>
- x11docker <https://gist.github.com/045b15812861661a24d515a703ac507b>
- x2goserver <https://gist.github.com/1dca02a02d236381688b88dd1e2eaba9>
- xbindkeys-config <https://gist.github.com/99f97c3d89fe55819fb8b6a2b7a742fe>
- xmonad-log <https://gist.github.com/dbfa5d72980e386cdf51531c913f108f>
- xmpp-client <https://gist.github.com/8ff53a73423c447d112613299b492aaf>
- xsuspender <https://gist.github.com/8f2a004569ea8c0d9f3babdd2d923d63>
- xurls <https://gist.github.com/a20e0dab84f3f276604ff2326619b273>
- yaml2json <https://gist.github.com/4bc176b544c979565ee06270aaa7c411>
- yeetgif <https://gist.github.com/3206356051955a2b6257080625f759ad>
- yj <https://gist.github.com/6a31e72ac69bb33c139cf81abed58c9e>
- yubikey-agent <https://gist.github.com/f4d79e4f89248e8499192130393e1633>
- zabbixctl <https://gist.github.com/6f5dc008f2c97a7bb78d4d15ca1f18a7>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/os-specific/linux/procps-ng/default.nix:55:3:
```
   |
55 |   installPhase = lib.optionalString watchOnly ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/procps-ng/default.nix:64:5:
```
   |
64 |     license = licenses.gpl2;
   |     ^
```
