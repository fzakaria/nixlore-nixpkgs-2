From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sentry-sdk: disable web test
Date: Fri, 28 Jan 2022 18:45:57 +0000
Message-ID: <157175.c1024508348@nixpkgs.nixlore.dev>
In-Reply-To: <157175@nixpkgs.nixlore.dev>
References: <157175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157175#issuecomment-1024508348
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these were all failing before, the python310 failures are mostly fixed on staging.

```
https://github.com/NixOS/nixpkgs/pull/157175

11 packages failed to build:
moz-phab python310Packages.django-rq python310Packages.sentry-sdk python310Packages.spacy python310Packages.spacy-loggers python310Packages.spacy-transformers python310Packages.textacy python310Packages.wandb python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy

11 packages built:
alerta-server cura gns3-gui gns3-server home-assistant-component-tests.sentry moodle-dl python39Packages.django-rq python39Packages.sentry-sdk python39Packages.spacy-loggers python39Packages.wandb tribler
```
