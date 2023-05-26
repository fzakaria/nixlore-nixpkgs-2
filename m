From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.yesod-core: fix build with Darwin sandbox enabled
Date: Fri, 26 May 2023 09:39:10 +0000
Message-ID: <234129.c1564109629@nixpkgs.nixlore.dev>
In-Reply-To: <234129@nixpkgs.nixlore.dev>
References: <234129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234129#issuecomment-1564109629
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234129` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- datalad
- datalad.dist

  8 packages failed to build:

- git-annex (haskellPackages.git-annex)
- git-annex.doc (haskellPackages.git-annex.doc)
- haskellPackages.yesod-auth-hashdb
- haskellPackages.yesod-auth-hashdb.doc
- python310Packages.git-annex-adapter
- python310Packages.git-annex-adapter.dist
- python311Packages.git-annex-adapter
- python311Packages.git-annex-adapter.dist

  90 packages built:

- haskellPackages.bugsnag-yesod
- haskellPackages.bugsnag-yesod.doc
- haskellPackages.classy-prelude-yesod
- haskellPackages.classy-prelude-yesod.doc
- haskellPackages.espial
- haskellPackages.espial.doc
- haskellPackages.fluffy
- haskellPackages.fluffy.data
- haskellPackages.fluffy.doc
- haskellPackages.hledger-web
- haskellPackages.hledger-web.doc
- haskellPackages.hs-opentelemetry-instrumentation-yesod
- haskellPackages.hs-opentelemetry-instrumentation-yesod.doc
- haskellPackages.rowdy-yesod
- haskellPackages.rowdy-yesod.doc
- haskellPackages.serversession-frontend-yesod
- haskellPackages.serversession-frontend-yesod.doc
- haskellPackages.yesod
- haskellPackages.yesod-alerts
- haskellPackages.yesod-alerts.doc
- haskellPackages.yesod-auth
- haskellPackages.yesod-auth-basic
- haskellPackages.yesod-auth-basic.doc
- haskellPackages.yesod-auth-lti13
- haskellPackages.yesod-auth-lti13.doc
- haskellPackages.yesod-auth-oauth
- haskellPackages.yesod-auth-oauth.doc
- haskellPackages.yesod-auth-oauth2
- haskellPackages.yesod-auth-oauth2.doc
- haskellPackages.yesod-auth.doc
- haskellPackages.yesod-autoreload
- haskellPackages.yesod-autoreload.doc
- haskellPackages.yesod-core
- haskellPackages.yesod-core.doc
- haskellPackages.yesod-default
- haskellPackages.yesod-default.doc
- haskellPackages.yesod-elements
- haskellPackages.yesod-elements.doc
- haskellPackages.yesod-eventsource
- haskellPackages.yesod-eventsource.doc
- haskellPackages.yesod-fb
- haskellPackages.yesod-fb.doc
- haskellPackages.yesod-form
- haskellPackages.yesod-form-bootstrap4
- haskellPackages.yesod-form-bootstrap4.doc
- haskellPackages.yesod-form-bulma
- haskellPackages.yesod-form-bulma.doc
- haskellPackages.yesod-form-multi
- haskellPackages.yesod-form-multi.doc
- haskellPackages.yesod-form.doc
- haskellPackages.yesod-gitrepo
- haskellPackages.yesod-gitrepo.doc
- haskellPackages.yesod-json
- haskellPackages.yesod-json.doc
- haskellPackages.yesod-markdown
- haskellPackages.yesod-markdown.doc
- haskellPackages.yesod-media-simple
- haskellPackages.yesod-media-simple.doc
- haskellPackages.yesod-newsfeed
- haskellPackages.yesod-newsfeed.doc
- haskellPackages.yesod-page-cursor
- haskellPackages.yesod-page-cursor.doc
- haskellPackages.yesod-paginator
- haskellPackages.yesod-paginator.doc
- haskellPackages.yesod-persistent
- haskellPackages.yesod-persistent.doc
- haskellPackages.yesod-recaptcha2
- haskellPackages.yesod-recaptcha2.doc
- haskellPackages.yesod-routes-flow
- haskellPackages.yesod-routes-flow.doc
- haskellPackages.yesod-sitemap
- haskellPackages.yesod-sitemap.doc
- haskellPackages.yesod-static
- haskellPackages.yesod-static.doc
- haskellPackages.yesod-table
- haskellPackages.yesod-table.doc
- haskellPackages.yesod-tableview
- haskellPackages.yesod-tableview.doc
- haskellPackages.yesod-test
- haskellPackages.yesod-test.doc
- haskellPackages.yesod-websockets
- haskellPackages.yesod-websockets-extra
- haskellPackages.yesod-websockets-extra.doc
- haskellPackages.yesod-websockets.doc
- haskellPackages.yesod.doc
- haskellPackages.ytl
- haskellPackages.ytl.doc
- haskellPackages.yu-utils
- haskellPackages.yu-utils.doc
- hledger-web

`nix run nixpkgs#nixpkgs-review -- pr 234129 --build-args '--relaxed-sandbox'`
