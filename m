From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oni2: init at 0.5.7
Date: Mon, 30 Aug 2021 09:49:41 +0000
Message-ID: <136101.c908203851@nixpkgs.nixlore.dev>
In-Reply-To: <136101@nixpkgs.nixlore.dev>
References: <136101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136101#issuecomment-908203851
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing for me,
```
error: builder for '/nix/store/03xiy4f1115anvcinx6xfqqj0k3sc82x-oni2-fetch-deps.drv' failed with exit code 1;
       last 10 log lines:
       >                                                 source: archive:https://registry.npmjs.org/@esy-ocaml/substs/-/substs-0.0.1.tgz#sha1:59ebdbbaedcda123fc7ed8fb2b302b7d819e9a46
       >                                                 error: error: error running curl: 'curl' '--silent' '--connect-timeout' '60' '--retry' '3' '--retry-delay' '5' '--fail' '--location' 'https://registry.npmjs.org/@esy-ocaml/substs/-/substs-0.0.1.tgz' '--output' '/build/_esy/release/tmp/esy-1dc69d/archive' '--write-out' '\n%{http_code}':
       >                                                        code: 0
       >                                                        stderr:
       >
       >                                                          fetching dist: archive:https://registry.npmjs.org/@esy-ocaml/substs/-/substs-0.0.1.tgz#sha1:59ebdbbaedcda123fc7ed8fb2b302b7d819e9a46
       > error: installation error
       >   fetching @esy-ocaml/substs@0.0.1
       > esy: exiting due to errors above
       > builder for '/nix/store/03xiy4f1115anvcinx6xfqqj0k3sc82x-oni2-fetch-deps.drv' failed with exit code 1
       For full logs, run 'nix log /nix/store/03xiy4f1115anvcinx6xfqqj0k3sc82x-oni2-fetch-deps.drv'.
error: 1 dependencies of derivation '/nix/store/iijrvcb1lfj9kxixdchs18r33ap2vsn6-oni2-0.5.7.drv' failed to build
