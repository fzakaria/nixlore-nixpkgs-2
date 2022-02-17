From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Net-SSLeay: 1.88 -> 1.92
Date: Thu, 17 Feb 2022 11:05:58 +0000
Message-ID: <160228.c1042833339@nixpkgs.nixlore.dev>
In-Reply-To: <160228@nixpkgs.nixlore.dev>
References: <160228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160228#issuecomment-1042833339
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, Should this go into staging-next if it's blocking darwin there (Cc: @jonringer)?

- Builds OK, no new failures
- Cross-build to aarch64-linux ~OK~ (Cross-builds OK locally, but not via [ofborg](https://logs.nix.ci/?key=nixos/nixpkgs.160228&attempt_id=c2250481-d44c-45d5-b64e-05643928a0c5))

Result of `nixpkgs-review pr 160228` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- openxpki

  1 package failed to build:

- public-inbox

  167 packages built:

- almanah
- amtterm
- biber
- blahtexml
- bluespec
- convos
- ddclient
- debian-devscripts
- evolution
- evolution-ews
- evolutionWithPlugins
- fusionInventory
- gcstar
- get_iplayer
- git-doc
- gitFull
- gnucash
- gtk-pipe-viewer
- hydra-unstable
- ikiwiki
- imapsync
- listadmin
- longview
- lumail
- manim
- munin
- nikto
- perl532Packages.AlienGMP
- perl532Packages.AlienWxWidgets
- perl532Packages.Alienm4
- perl532Packages.Alienpatch
- perl532Packages.AppMusicChordPro
- perl532Packages.Appcpanminus
- perl532Packages.CPAN
- perl532Packages.CPANMini
- perl532Packages.CPANUploader
- perl532Packages.Connector
- perl532Packages.CryptSSLeay
- perl532Packages.DistZilla
- perl532Packages.DistZillaPluginBundleTestingMania
- perl532Packages.DistZillaPluginCheckChangeLog
- perl532Packages.DistZillaPluginMojibakeTests
- perl532Packages.DistZillaPluginTestNoTabs (perl532Packages.DistZillaPluginNoTabsTests)
- perl532Packages.DistZillaPluginPodWeaver
- perl532Packages.DistZillaPluginReadmeAnyFromPod
- perl532Packages.DistZillaPluginReadmeMarkdownFromPod
- perl532Packages.DistZillaPluginTestCPANChanges
- perl532Packages.DistZillaPluginTestCPANMetaJSON
- perl532Packages.DistZillaPluginTestCompile
- perl532Packages.DistZillaPluginTestDistManifest
- perl532Packages.DistZillaPluginTestEOL
- perl532Packages.DistZillaPluginTestKwalitee
- perl532Packages.DistZillaPluginTestMinimumVersion
- perl532Packages.DistZillaPluginTestPerlCritic
- perl532Packages.DistZillaPluginTestPodLinkCheck
- perl532Packages.DistZillaPluginTestPortability
- perl532Packages.DistZillaPluginTestSynopsis
- perl532Packages.DistZillaPluginTestUnusedVars
- perl532Packages.DistZillaPluginTestVersion
- perl532Packages.DistZillaRoleFileWatcher
- perl532Packages.FinanceQuote
- perl532Packages.GeoIP2
- perl532Packages.IOAsyncSSL
- perl532Packages.IOSocketSSL
- perl532Packages.LWPProtocolConnect (perl532Packages.LWPProtocolconnect)
- perl532Packages.LWPProtocolHttps (perl532Packages.LWPProtocolhttps)
- perl532Packages.MathGMP
- perl532Packages.MetaCPANClient
- perl532Packages.MongoDB
- perl532Packages.NetAmazonEC2
- perl532Packages.NetAmazonMechanicalTurk
- perl532Packages.NetHTTPSNB
- perl532Packages.NetIMAPClient
- perl532Packages.NetSMTPSSL
- perl532Packages.NetSMTPTLS
- perl532Packages.NetSMTPTLSButMaintained
- perl532Packages.NetSSHPerl
- perl532Packages.NetSSLeay
- perl532Packages.NetTwitterLite
- perl532Packages.PerconaToolkit
- perl532Packages.ProtocolHTTP2
- perl532Packages.RESTClient
- perl532Packages.SOAPLite
- perl532Packages.WWWTwilioAPI
- perl532Packages.WWWYoutubeViewer
- perl532Packages.WebServiceLinode
- perl532Packages.Wx
- perl532Packages.WxGLCanvas
- perl532Packages.XMLRPCLite
- perl534Packages.AlienGMP
- perl534Packages.AlienWxWidgets
- perl534Packages.Alienm4
- perl534Packages.Alienpatch
- perl534Packages.AppMusicChordPro
- perl534Packages.Appcpanminus
- perl534Packages.CPAN
- perl534Packages.CPANMini
- perl534Packages.CPANUploader
- perl534Packages.Connector
- perl534Packages.CryptSSLeay
- perl534Packages.DistZilla
- perl534Packages.DistZillaPluginBundleTestingMania
- perl534Packages.DistZillaPluginCheckChangeLog
- perl534Packages.DistZillaPluginMojibakeTests
- perl534Packages.DistZillaPluginTestNoTabs (perl534Packages.DistZillaPluginNoTabsTests)
- perl534Packages.DistZillaPluginPodWeaver
- perl534Packages.DistZillaPluginReadmeAnyFromPod
- perl534Packages.DistZillaPluginReadmeMarkdownFromPod
- perl534Packages.DistZillaPluginTestCPANChanges
- perl534Packages.DistZillaPluginTestCPANMetaJSON
- perl534Packages.DistZillaPluginTestCompile
- perl534Packages.DistZillaPluginTestDistManifest
- perl534Packages.DistZillaPluginTestEOL
- perl534Packages.DistZillaPluginTestKwalitee
- perl534Packages.DistZillaPluginTestMinimumVersion
- perl534Packages.DistZillaPluginTestPerlCritic
- perl534Packages.DistZillaPluginTestPodLinkCheck
- perl534Packages.DistZillaPluginTestPortability
- perl534Packages.DistZillaPluginTestSynopsis
- perl534Packages.DistZillaPluginTestUnusedVars
- perl534Packages.DistZillaPluginTestVersion
- perl534Packages.DistZillaRoleFileWatcher
- perl534Packages.FinanceQuote
- perl534Packages.GeoIP2
- perl534Packages.IOAsyncSSL
- perl534Packages.IOSocketSSL
- perl534Packages.LWPProtocolConnect (perl534Packages.LWPProtocolconnect)
- perl534Packages.LWPProtocolHttps (perl534Packages.LWPProtocolhttps)
- perl534Packages.MathGMP
- perl534Packages.MetaCPANClient
- perl534Packages.MongoDB
- perl534Packages.NetAmazonEC2
- perl534Packages.NetAmazonMechanicalTurk
- perl534Packages.NetHTTPSNB
- perl534Packages.NetIMAPClient
- perl534Packages.NetSMTPSSL
- perl534Packages.NetSMTPTLS
- perl534Packages.NetSMTPTLSButMaintained
- perl534Packages.NetSSHPerl
- perl534Packages.NetSSLeay
- perl534Packages.NetTwitterLite
- perl534Packages.PerconaToolkit
- perl534Packages.ProtocolHTTP2
- perl534Packages.RESTClient
- perl534Packages.SOAPLite
- perl534Packages.WWWTwilioAPI
- youtube-viewer (perl534Packages.WWWYoutubeViewer)
- perl534Packages.WebServiceLinode
- perl534Packages.Wx
- perl534Packages.WxGLCanvas
- perl534Packages.XMLRPCLite
- pipe-viewer
- popfile
- remotebox
- rt
- shelldap
- shutter
- sieve-connect
- slic3r
- slimserver
- spamassassin
- swaks
- sympa
- tectonic
- texlive.combined.scheme-full
- yosys-bluespec
- zoneminder
