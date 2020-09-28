From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: 0.31.0 -> 0.32.0
Date: Mon, 28 Sep 2020 13:27:49 +0000
Message-ID: <98622.c700006294@nixpkgs.nixlore.dev>
In-Reply-To: <98622@nixpkgs.nixlore.dev>
References: <98622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98622#issuecomment-700006294
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The order of the output is different, but content is the same when sorted.

Build output from Darwin (the previous commit):
```
go: downloading github.com/alecthomas/chroma v0.8.0
go: downloading github.com/docker/docker v1.13.1
go: downloading github.com/gdamore/tcell v1.3.0
go: downloading github.com/xanzy/go-gitlab v0.33.0
go: downloading k8s.io/client-go v10.0.0+incompatible
go: downloading github.com/google/go-github/v26 v26.1.3
go: downloading github.com/docker/docker-credential-helpers v0.6.3
go: downloading github.com/rivo/tview v0.0.0-20200108161608-1316ea7a4b35
go: downloading github.com/pkg/profile v1.5.0
go: downloading github.com/radovskyb/watcher v1.0.7
go: downloading github.com/ovh/cds v0.0.0-20200131143542-5e69464c6598
go: downloading github.com/olekukonko/tablewriter v0.0.4
go: downloading github.com/mattn/go-runewidth v0.0.7
go: downloading k8s.io/apimachinery v0.0.0-20190223094358-dcb391cde5ca
go: downloading golang.org/x/text v0.3.3
go: downloading golang.org/x/sys v0.0.0-20200803210538-64077c9b5642
go: downloading github.com/olebedev/config v0.0.0-20190528211619-364964f3a8e4
go: downloading github.com/hashicorp/go-retryablehttp v0.6.4
go: downloading github.com/VictorAvelar/devto-api-go v1.0.0
go: downloading github.com/gdamore/encoding v1.0.0
go: downloading k8s.io/klog v0.2.0
go: downloading github.com/gogo/protobuf v1.2.1
go: downloading github.com/imdario/mergo v0.3.8
go: downloading github.com/pkg/errors v0.9.1
go: downloading github.com/andygrunwald/go-gerrit v0.0.0-20190825170856-5959a9bf9ff8
go: downloading github.com/dustin/go-humanize v1.0.0
go: downloading golang.org/x/crypto v0.0.0-20200622213623-75b288015ac9
go: downloading github.com/logrusorgru/aurora v0.0.0-20190803045625-94edacc10f9b
go: downloading github.com/briandowns/openweathermap v0.0.0-20180804155945-5f41b7c9d92d
go: downloading github.com/zorkian/go-datadog-api v2.29.0+incompatible
go: downloading github.com/docker/go-connections v0.4.0
go: downloading github.com/rivo/uniseg v0.1.0
go: downloading golang.org/x/net v0.0.0-20200707034311-ab3426394381
go: downloading k8s.io/api v0.0.0-20181204000039-89a74a8d264d
go: downloading github.com/google/gofuzz v1.0.0
go: downloading golang.org/x/time v0.0.0-20191024005414-555d28b269f0
go: downloading golang.org/x/oauth2 v0.0.0-20200107190931-bf48bf16ab8d
go: downloading github.com/lucasb-eyer/go-colorful v1.0.2
go: downloading github.com/microsoft/azure-devops-go-api/azuredevops v0.0.0-20191014190507-26902c1d4325
go: downloading github.com/docker/distribution v2.7.1+incompatible
go: downloading github.com/digitalocean/godo v1.42.1
go: downloading github.com/google/go-querystring v1.0.0
go: downloading google.golang.org/api v0.30.0
go: downloading github.com/wtfutil/spotigopher v0.0.0-20191127141047-7d8168fe103a
go: downloading code.cloudfoundry.org/bytefmt v0.0.0-20190819182555-854d396b647c
go: downloading sigs.k8s.io/yaml v1.1.0
go: downloading github.com/shirou/gopsutil v2.20.7+incompatible
go: downloading github.com/PagerDuty/go-pagerduty v0.0.0-20191002190746-f60f4fc45222
go: downloading gopkg.in/yaml.v2 v2.3.0
go: downloading github.com/spf13/pflag v1.0.5
go: downloading github.com/json-iterator/go v1.1.7
go: downloading github.com/godbus/dbus v4.1.0+incompatible
go: downloading github.com/cenkalti/backoff v2.2.1+incompatible
go: downloading github.com/dlclark/regexp2 v1.2.0
go: downloading github.com/hekmon/transmissionrpc v0.0.0-20190525133028-1d589625bacd
go: downloading github.com/wtfutil/todoist v0.0.2-0.20191216004217-0ec29ceda61a
go: downloading github.com/stretchr/testify v1.6.1
go: downloading google.golang.org/appengine v1.6.6
go: downloading github.com/opencontainers/go-digest v1.0.0-rc1
go: downloading github.com/google/uuid v1.1.1
go: downloading cloud.google.com/go v0.62.0
go: downloading github.com/adlio/trello v1.7.0
go: downloading github.com/zmb3/spotify v0.0.0-20191010212056-e12fb981aacb
go: downloading github.com/danwakefield/fnmatch v0.0.0-20160403171240-cbb64ac3d964
go: downloading github.com/pmezard/go-difflib v1.0.0
go: downloading github.com/googleapis/gnostic v0.1.0
go: downloading gotest.tools v2.2.0+incompatible
go: downloading github.com/chzyer/readline v0.0.0-20180603132655-2972be24d48e
go: downloading github.com/mmcdole/gofeed v1.0.0
go: downloading github.com/gregjones/httpcache v0.0.0-20190212212710-3befbb6ad0cc
go: downloading github.com/golang/protobuf v1.4.2
go: downloading github.com/hekmon/cunits v2.0.1+incompatible
go: downloading github.com/docker/go-units v0.4.0
go: downloading gopkg.in/inf.v0 v0.9.1
go: downloading google.golang.org/protobuf v1.25.0
go: downloading github.com/mmcdole/goxpp v0.0.0-20181012175147-0068e33feabf
go: downloading github.com/jessevdk/go-flags v1.4.0
go: downloading github.com/google/go-cmp v0.5.1
go: downloading gopkg.in/yaml.v3 v3.0.0-20200313102051-9f266ea9e77c
go: downloading github.com/Microsoft/go-winio v0.4.14
go: downloading github.com/hashicorp/go-cleanhttp v0.5.1
go: downloading github.com/peterbourgon/diskv v2.0.1+incompatible
go: downloading github.com/StackExchange/wmi v0.0.0-20190523213315-cbe66965904d
go: downloading github.com/modern-go/concurrent v0.0.0-20180306012644-bacd9c7ef1dd
go: downloading github.com/gophercloud/gophercloud v0.5.0
go: downloading github.com/davecgh/go-spew v1.1.1
go: downloading github.com/nicklaw5/helix v0.5.9
go: downloading github.com/PuerkitoBio/goquery v1.5.0
go: downloading github.com/modern-go/reflect2 v1.0.1
go: downloading github.com/andybalholm/cascadia v1.0.0
go: downloading github.com/google/btree v1.0.0
go: downloading google.golang.org/grpc v1.29.1
go: downloading github.com/go-ole/go-ole v1.2.4
go: downloading github.com/googleapis/gax-go/v2 v2.0.5
go: downloading go.opencensus.io v0.22.4
go: downloading github.com/Azure/go-autorest v11.1.2+incompatible
go: downloading github.com/dgrijalva/jwt-go v3.2.0+incompatible
go: downloading github.com/golang/groupcache v0.0.0-20200121045136-8c9f03a8e57e
go: downloading google.golang.org/genproto v0.0.0-20200804131852-c06518451d9c
go: downloading github.com/ovh/venom v0.25.0
go: downloading github.com/sguiheux/go-coverage v0.0.0-20190710153556-287b082a7197
go: downloading github.com/sirupsen/logrus v1.4.2
go: downloading github.com/mgutz/ansi v0.0.0-20170206155736-9520e82c474b
go: downloading gopkg.in/AlecAivazis/survey.v1 v1.7.1
go: downloading github.com/fsamin/go-dump v1.0.9
go: downloading github.com/fatih/color v1.7.0
go: downloading github.com/spf13/cobra v0.0.5
go: downloading github.com/pborman/uuid v1.2.0
go: downloading github.com/mattn/go-isatty v0.0.12
go: downloading github.com/maruel/panicparse v1.3.0
go: downloading github.com/go-gorp/gorp v2.0.0+incompatible
go: downloading github.com/mitchellh/hashstructure v0.0.0-20170609045927-2bca23e0e452
go: downloading github.com/konsorten/go-windows-terminal-sequences v1.0.2
go: downloading github.com/eapache/go-resiliency v1.1.0
go: downloading github.com/spf13/afero v1.2.2
go: downloading github.com/inconshreveable/mousetrap v1.0.0
go: downloading github.com/ovh/cds/sdk/interpolate v0.0.0-20190319104452-71125b036b25
go: downloading github.com/mitchellh/mapstructure v1.1.2
go: downloading github.com/mattn/go-colorable v0.1.6
go: downloading github.com/kballard/go-shellquote v0.0.0-20180428030007-95032a82bc51
go: downloading github.com/mndrix/tap-go v0.0.0-20170113192335-56cca451570b
go: downloading github.com/smartystreets/assertions v0.0.0-20180927180507-b2de0cb4f26d
go: downloading github.com/hashicorp/hcl v1.0.0
go: downloading github.com/aokoli/goutils v1.1.0
go: downloading github.com/huandu/xstrings v1.2.0
installing
hash mismatch in fixed-output derivation '/nix/store/cbn96y1r2h21a9zrsrr1ffgm25nlbcgg-wtf-0.32.0-go-modules':
  wanted: sha256:0l1q29mdb13ir7n1x65jfnrmy1lamlsa6hm2jagf6yjbm6wf1kw4
  got:    sha256:0p4cy7snxkx5in7c0nsy6bm0f1gn297rzwalm5rdfvhgdlb102nw
cannot build derivation '/nix/store/hfkjz60aksbgy7x9xmrbbbi30rjmzmp7-wtf-0.32.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hfkjz60aksbgy7x9xmrbbbi30rjmzmp7-wtf-0.32.0.drv' failed
```
